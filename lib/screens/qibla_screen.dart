import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/ug.dart';
import '../services/compass_service.dart';
import '../services/qibla_math.dart';
import '../widgets/brand.dart';

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  double? _qibla; // kuzeyden derece
  double? _km;
  String? _problem;
  bool _loading = true;
  bool _wasAligned = false;
  bool _stale = false; // son bilinen konumdan gösteriliyor

  @override
  void initState() {
    super.initState();
    _locate();
  }

  Future<void> _locate() async {
    setState(() {
      _loading = true;
      _problem = null;
    });
    _stale = false;
    final prefs = await SharedPreferences.getInstance();
    // Daha önce bulunan konum varsa kıbleyi hemen göster; GPS gelirse güncellenir.
    final last = prefs.getString('qibla_last');
    if (last != null) {
      final p = last.split(',');
      final la = double.tryParse(p[0]), lo = double.tryParse(p.length > 1 ? p[1] : '');
      if (la != null && lo != null) {
        _qibla = QiblaMath.bearing(la, lo);
        _km = QiblaMath.distanceKm(la, lo);
        _stale = true;
        if (mounted) setState(() => _loading = false);
      }
    }
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Ug.locationNeeded;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        throw Ug.locationNeeded;
      }
      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 20),
      );
      _qibla = QiblaMath.bearing(pos.latitude, pos.longitude);
      _km = QiblaMath.distanceKm(pos.latitude, pos.longitude);
      _stale = false;
      await prefs.setString('qibla_last', '${pos.latitude},${pos.longitude}');
    } catch (e) {
      // Daha önce çalışmış bir konum varsa onu kullanmaya devam et.
      if (_qibla == null) _problem = e is String ? e : Ug.locationNeeded;
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: BrandAppBar(title: Ug.qiblaTitle),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: _loading
              ? const CircularProgressIndicator()
              : _problem != null
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Text(_problem!, textAlign: TextAlign.center, style: tt.bodyLarge),
                        const SizedBox(height: 16),
                        FilledButton(onPressed: _locate, child: Text(Ug.retry)),
                      ]),
                    )
                  : _compass(tt),
        ),
      ),
    );
  }

  Widget _compass(TextTheme tt) {
    final stream = CompassService.stream;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: StreamBuilder<double>(
        stream: stream,
        builder: (context, snap) {
          final heading = snap.data; // null = sensör yok / henüz veri yok
          final hasSensor = stream != null && !snap.hasError;
          final h = (heading ?? 0).toDouble();
          final delta = QiblaMath.delta(_qibla!, h);
          final aligned = heading != null && delta.abs() <= 3;
          if (aligned && !_wasAligned) HapticFeedback.mediumImpact();
          _wasAligned = aligned;

          return Column(mainAxisSize: MainAxisSize.min, children: [
            AspectRatio(
              aspectRatio: 1,
              child: Stack(alignment: Alignment.center, children: [
                // Kadran: telefon döndükçe ters yönde döner; Kabe işareti kıble açısında.
                Transform.rotate(
                  angle: -h * math.pi / 180,
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: _DialPainter(_qibla!, aligned, Theme.of(context).colorScheme),
                  ),
                ),
                // Sabit işaretçi (telefonun üstü)
                Align(
                  alignment: Alignment.topCenter,
                  child: Icon(Icons.arrow_drop_down,
                      size: 44, color: aligned ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurface),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Text(
              aligned ? Ug.qiblaAligned : Ug.qiblaDegrees(_qibla!.round()),
              style: tt.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700, color: aligned ? Theme.of(context).colorScheme.primary : null),
            ),
            const SizedBox(height: 4),
            Text(Ug.qiblaDistance(_km!.round())),
            if (_stale) Text(Ug.qiblaLastKnown, style: tt.bodySmall),
            const SizedBox(height: 12),
            Text(hasSensor ? Ug.calibrate : Ug.noCompass,
                textAlign: TextAlign.center, style: tt.bodySmall),
            const SizedBox(height: 4),
            Text(Ug.qiblaHint, textAlign: TextAlign.center, style: tt.bodySmall),
          ]);
        },
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  final double qibla;
  final bool aligned;
  final ColorScheme cs;
  _DialPainter(this.qibla, this.aligned, this.cs);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = math.min(size.width, size.height) / 2 - 24;

    canvas.drawCircle(c, r, Paint()..color = cs.surfaceContainerHighest.withOpacity(0.6));
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = aligned ? cs.primary : Brand.ochre,
    );

    // Derece çizgileri
    final tick = Paint()
      ..color = cs.onSurface.withOpacity(0.6)
      ..strokeWidth = 1.5;
    for (var a = 0; a < 360; a += 10) {
      final long = a % 90 == 0;
      final rad = (a - 90) * math.pi / 180;
      final p1 = c + Offset.fromDirection(rad, r - (long ? 20 : 10));
      final p2 = c + Offset.fromDirection(rad, r - 2);
      canvas.drawLine(p1, p2, tick..strokeWidth = long ? 3 : 1.5);
    }

    // Kuzey harfi
    final tp = TextPainter(
      text: TextSpan(
          text: Ug.north,
          style: const TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.w700)),
      textDirection: TextDirection.rtl,
    )..layout();
    tp.paint(canvas, c + Offset(-tp.width / 2, -r + 24));

    // Kıble çizgisi + Kabe işareti
    final rad = (qibla - 90) * math.pi / 180;
    final tip = c + Offset.fromDirection(rad, r - 46);
    canvas.drawLine(
        c, tip, Paint()..color = cs.primary..strokeWidth = 5..strokeCap = StrokeCap.round);
    canvas.drawCircle(c, 8, Paint()..color = cs.primary);
    final kaaba = Rect.fromCenter(center: tip, width: 34, height: 34);
    canvas.drawRRect(
        RRect.fromRectAndRadius(kaaba, const Radius.circular(5)), Paint()..color = cs.onSurface);
    canvas.drawRect(
        Rect.fromLTWH(kaaba.left, kaaba.top + 9, kaaba.width, 5), Paint()..color = Brand.ochre);
  }

  @override
  bool shouldRepaint(covariant _DialPainter old) =>
      old.qibla != qibla || old.aligned != aligned || old.cs != cs;
}
