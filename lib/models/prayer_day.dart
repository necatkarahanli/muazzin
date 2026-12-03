import '../l10n/ug.dart';

/// Diyanet'in aylık vakit verisindeki tek bir gün.
class PrayerDay {
  final DateTime date; // yerel gün (00:00)
  final int hijriDay;
  final int hijriMonth;
  final int hijriYear;
  final String hijriLong;
  final Map<String, DateTime> times; // imsak, gunes, ogle, ikindi, aksam, yatsi

  PrayerDay({
    required this.date,
    required this.hijriDay,
    required this.hijriMonth,
    required this.hijriYear,
    required this.hijriLong,
    required this.times,
  });

  static const prayerKeys = ['imsak', 'gunes', 'ogle', 'ikindi', 'aksam', 'yatsi'];
  static Map<String, String> get prayerNames => Ug.prayerNames;

  /// Beyaz günler: her Hicri ayın 13, 14, 15. günleri.
  bool get isWhiteDay => hijriDay >= 13 && hijriDay <= 15;

  /// Pazartesi veya Perşembe.
  bool get isMonThu =>
      date.weekday == DateTime.monday || date.weekday == DateTime.thursday;

  bool get isFastingDay => isWhiteDay || isMonThu;

  String get fastingLabel {
    if (isWhiteDay && isMonThu) return Ug.whiteAndMonThu(date);
    if (isWhiteDay) return Ug.whiteDayFast;
    if (isMonThu) return Ug.monThuFast(date);
    return '';
  }

  /// Hicri tarih, Uygurca ay adıyla.
  String get hijriUg => Ug.hijri(hijriDay, hijriMonth, hijriYear);

  /// Aladhan takvim yanıtındaki tek bir gün.
  /// timings: "06:25 (+03)" gibi, sondaki saat dilimi eki atılır.
  /// date.gregorian.date "dd-MM-yyyy"; date.hijri: day, month.number, year.
  factory PrayerDay.fromAladhan(Map<String, dynamic> j) {
    final d = j['date'] as Map<String, dynamic>;
    final g = (d['gregorian']['date'] as String).split('-');
    final date = DateTime(int.parse(g[2]), int.parse(g[1]), int.parse(g[0]));

    final hijri = d['hijri'] as Map<String, dynamic>;
    final hd = int.parse('${hijri['day']}');
    final hm = int.parse('${hijri['month']['number']}');
    final hy = int.parse('${hijri['year']}');

    final t = j['timings'] as Map<String, dynamic>;
    DateTime at(String key) {
      final hhmm = ('${t[key]}').trim().split(' ').first;
      final p = hhmm.split(':');
      return DateTime(date.year, date.month, date.day, int.parse(p[0]), int.parse(p[1]));
    }

    return PrayerDay(
      date: date,
      hijriDay: hd,
      hijriMonth: hm,
      hijriYear: hy,
      hijriLong: '',
      times: {
        'imsak': at('Fajr'),
        'gunes': at('Sunrise'),
        'ogle': at('Dhuhr'),
        'ikindi': at('Asr'),
        'aksam': at('Maghrib'),
        'yatsi': at('Isha'),
      },
    );
  }

  /// Diyanet vakit tablosundaki tek bir gün (ezanvakti yansıması).
  /// MiladiTarihKisa "dd.MM.yyyy", HicriTarihKisa "d.M.yyyy"; Imsak, Gunes, Ogle,
  /// Ikindi, Aksam, Yatsi "HH:mm". Hicri alan okunamazsa hesapla yaklaşıkla bulunur.
  factory PrayerDay.fromDiyanet(Map<String, dynamic> j) {
    final g = ('${j['MiladiTarihKisa']}').trim().split('.');
    final date = DateTime(int.parse(g[2]), int.parse(g[1]), int.parse(g[0]));

    int hd, hm, hy;
    try {
      final h = ('${j['HicriTarihKisa']}').trim().split('.');
      hd = int.parse(h[0]);
      hm = int.parse(h[1]);
      hy = int.parse(h[2]);
    } catch (_) {
      final a = _approxHijri(date);
      hd = a[0];
      hm = a[1];
      hy = a[2];
    }

    DateTime at(String key) {
      final p = ('${j[key]}').trim().split(':');
      return DateTime(date.year, date.month, date.day, int.parse(p[0]), int.parse(p[1]));
    }

    return PrayerDay(
      date: date,
      hijriDay: hd,
      hijriMonth: hm,
      hijriYear: hy,
      hijriLong: '${j['HicriTarihUzun'] ?? ''}',
      times: {
        'imsak': at('Imsak'),
        'gunes': at('Gunes'),
        'ogle': at('Ogle'),
        'ikindi': at('Ikindi'),
        'aksam': at('Aksam'),
        'yatsi': at('Yatsi'),
      },
    );
  }

  /// Yaklaşık Hicri tarih (tablo tabanlı sivil takvim; gerçekten 1-2 gün sapabilir).
  static List<int> _approxHijri(DateTime d) {
    final jd = DateTime.utc(d.year, d.month, d.day).difference(DateTime.utc(2000, 1, 1)).inDays + 2451545;
    final l = jd - 1948440 + 10632;
    final n = (l - 1) ~/ 10631;
    final l2 = l - 10631 * n + 354;
    final j = ((10985 - l2) ~/ 5316) * ((50 * l2) ~/ 17719) + (l2 ~/ 5670) * ((43 * l2) ~/ 15238);
    final l3 = l2 - ((30 - j) ~/ 15) * ((17719 * j) ~/ 50) - (j ~/ 16) * ((15238 * j) ~/ 43) + 29;
    final m = (24 * l3) ~/ 709;
    final day = l3 - (709 * m) ~/ 24;
    final y = 30 * n + j - 30;
    return [day, m, y];
  }
}
