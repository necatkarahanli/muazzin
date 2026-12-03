import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/prayer_day.dart';

/// Ülke / şehir (bölge) / ilçe seçimi ve Diyanet vakit tablosu.
/// Giriş veya anahtar gerekmez. Kaynak: ezanvakti.emushaf.net
/// (Diyanet İşleri Başkanlığı vakit verisini herkese açık sunan bir yansıma).
/// Bu servis Diyanet'in kendisi değildir; kapalıysa liste yüklenemez.
class Place {
  final String id;
  final String name; // Latin (Türkçe) ad
  final String nameEn;
  const Place(this.id, this.name, this.nameEn);

  /// Ekranda gösterilen ad: ülke için Uygurca karşılık varsa o.
  String get label => name;

  Map<String, dynamic> toJson() => {'id': id, 'n': name, 'e': nameEn};
  factory Place.fromJson(Map<String, dynamic> j) =>
      Place('${j['id']}', '${j['n']}', '${j['e']}');
}

class DiyanetApi {
  static const _host = 'ezanvakti.emushaf.net';

  // ---- Küçük yardımcılar ----
  static String _titleCase(String s) {
    // "AFYONKARAHİSAR" -> "Afyonkarahisar" (Türkçe i/ı harflerine dikkat)
    final lower = s
        .replaceAll('İ', 'i')
        .replaceAll('I', 'ı')
        .toLowerCase();
    return lower
        .split(' ')
        .map((w) => w.isEmpty
            ? w
            : (w[0] == 'i' ? 'İ' : w[0] == 'ı' ? 'I' : w[0].toUpperCase()) + w.substring(1))
        .join(' ');
  }

  /// Uygurca ülke adı eşleştirmesi için normalleştirme (assets/data/countries_ug.json
  /// anahtarlarıyla aynı kural: Türkçe/aksanlı harfler sadeleşir, yalnız a-z0-9 kalır).
  static String norm(String s) {
    const map = {
      'ı': 'i', 'İ': 'i', 'ş': 's', 'Ş': 's', 'ğ': 'g', 'Ğ': 'g', 'ü': 'u', 'Ü': 'u',
      'ö': 'o', 'Ö': 'o', 'ç': 'c', 'Ç': 'c', 'â': 'a', 'Â': 'a', 'î': 'i', 'Î': 'i',
      'û': 'u', 'Û': 'u', 'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', 'á': 'a', 'à': 'a',
      'ä': 'a', 'ó': 'o', 'ô': 'o', 'ú': 'u', 'í': 'i', 'ñ': 'n', 'ß': 'ss',
    };
    final b = StringBuffer();
    for (final r in s.runes) {
      final ch = String.fromCharCode(r);
      b.write(map[ch] ?? ch);
    }
    return b.toString().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  static Map<String, String>? _ug;
  static Future<Map<String, String>> _ugCountries() async {
    if (_ug != null) return _ug!;
    try {
      final raw = await rootBundle.loadString('assets/data/countries_ug.json');
      _ug = (jsonDecode(raw) as Map).cast<String, String>();
    } catch (_) {
      _ug = {};
    }
    return _ug!;
  }

  // ---- Ağ ----
  /// Birden çok adresi sırayla dener (yol biçimi / sorgu biçimi).
  static Future<dynamic> _getJson(List<Uri> urls) async {
    Object? last;
    for (final u in urls) {
      try {
        final r = await http.get(u).timeout(const Duration(seconds: 20));
        if (r.statusCode != 200) {
          last = 'HTTP ${r.statusCode}';
          continue;
        }
        final body = utf8.decode(r.bodyBytes);
        final j = jsonDecode(body);
        if (j is List && j.isNotEmpty) return j;
        last = 'Boş yanıt: ${body.length > 120 ? body.substring(0, 120) : body}';
      } catch (e) {
        last = e;
      }
    }
    throw Exception('$last');
  }

  /// Liste isteklerini 30 gün önbellekler; ağ yoksa eski listeyi kullanır.
  static Future<List<Place>> _cachedList(
      String cacheKey, List<Uri> urls, Place Function(Map<String, dynamic>) parse) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('dy_$cacheKey');
    final at = prefs.getInt('dy_$cacheKey|t') ?? 0;
    final fresh = DateTime.now().millisecondsSinceEpoch - at <
        const Duration(days: 30).inMilliseconds;
    List<Place> fromRaw(String r) => (jsonDecode(r) as List)
        .map((e) => Place.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
    if (raw != null && fresh) return fromRaw(raw);
    try {
      final data = await _getJson(urls);
      final list = (data as List).map((e) => parse((e as Map).cast<String, dynamic>())).toList();
      await prefs.setString('dy_$cacheKey', jsonEncode(list.map((p) => p.toJson()).toList()));
      await prefs.setInt('dy_$cacheKey|t', DateTime.now().millisecondsSinceEpoch);
      return list;
    } catch (_) {
      if (raw != null) return fromRaw(raw);
      rethrow;
    }
  }

  static String _s(Map<String, dynamic> j, List<String> keys) {
    for (final k in keys) {
      if (j[k] != null) return '${j[k]}';
    }
    // Alan adı farklıysa: sonu verilen ekle biten ilk alan
    return '';
  }

  static String _idOf(Map<String, dynamic> j, String prefix) {
    final v = _s(j, ['${prefix}ID', '${prefix}Id', '${prefix}id']);
    if (v.isNotEmpty) return v;
    for (final e in j.entries) {
      if (e.key.toLowerCase().endsWith('id')) return '${e.value}';
    }
    return '';
  }

  /// Ülkeler (Uygurca adı varsa Uygurca gösterilir, Uygurca ada göre sıralanır).
  static Future<List<Place>> countries() async {
    final ug = await _ugCountries();
    final list = await _cachedList(
      'countries',
      [Uri.https(_host, '/ulkeler')],
      (j) => Place(_idOf(j, 'Ulke'), _s(j, ['UlkeAdi']), _s(j, ['UlkeAdiEn'])),
    );
    final out = list.map((p) {
      final u = ug[norm(p.nameEn)] ?? ug[norm(p.name)];
      return Place(p.id, u ?? _titleCase(p.name), p.nameEn);
    }).toList();
    // Türkiye en üste, gerisi alfabetik
    out.sort((a, b) {
      final at = norm(a.nameEn) == 'turkiye' || norm(a.nameEn) == 'turkey';
      final bt = norm(b.nameEn) == 'turkiye' || norm(b.nameEn) == 'turkey';
      if (at != bt) return at ? -1 : 1;
      return a.name.compareTo(b.name);
    });
    return out;
  }

  /// Seçilen ülkenin şehirleri / bölgeleri.
  static Future<List<Place>> cities(String countryId) => _cachedList(
        'cities_$countryId',
        [
          Uri.https(_host, '/sehirler/$countryId'),
          Uri.https(_host, '/sehirler', {'ulke': countryId}),
        ],
        (j) => Place(_idOf(j, 'Sehir'), _titleCase(_s(j, ['SehirAdi'])), _s(j, ['SehirAdiEn'])),
      ).then((l) => l..sort((a, b) => a.name.compareTo(b.name)));

  /// Seçilen şehrin ilçeleri.
  static Future<List<Place>> districts(String cityId) => _cachedList(
        'districts_$cityId',
        [
          Uri.https(_host, '/ilceler/$cityId'),
          Uri.https(_host, '/ilceler', {'sehir': cityId}),
        ],
        (j) => Place(_idOf(j, 'Ilce'), _titleCase(_s(j, ['IlceAdi'])), _s(j, ['IlceAdiEn'])),
      ).then((l) => l..sort((a, b) => a.name.compareTo(b.name)));

  /// Varsayılan konum: İstanbul. Listeden (Türkiye > İstanbul > İstanbul) bulunur,
  /// bulunamazsa/ağ yoksa bilinen Diyanet ilçe kimliği (9541) kullanılır.
  static Future<String> defaultIstanbulId() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('dy_default_istanbul');
    if (saved != null) return saved;
    try {
      final cs = await countries();
      final tr = cs.firstWhere((c) => norm(c.nameEn) == 'turkiye' || norm(c.nameEn) == 'turkey');
      final cities = await DiyanetApi.cities(tr.id);
      final ist = cities.firstWhere((c) => norm(c.name) == 'istanbul' || norm(c.nameEn) == 'istanbul');
      final ds = await DiyanetApi.districts(ist.id);
      final d = ds.firstWhere((d) => norm(d.name) == 'istanbul' || norm(d.nameEn) == 'istanbul');
      await prefs.setString('dy_default_istanbul', d.id);
      return d.id;
    } catch (_) {
      return '9541';
    }
  }

  /// İlçenin Diyanet vakit tablosu (bugünden itibaren yaklaşık 30 gün).
  static Future<List<dynamic>> timesRaw(String districtId) async {
    final data = await _getJson([
      Uri.https(_host, '/vakitler/$districtId'),
      Uri.https(_host, '/vakitler', {'ilce': districtId}),
    ]);
    return data as List<dynamic>;
  }

  static List<PrayerDay> parseTimes(String raw) => (jsonDecode(raw) as List)
      .map((e) => PrayerDay.fromDiyanet((e as Map).cast<String, dynamic>()))
      .toList();
}
