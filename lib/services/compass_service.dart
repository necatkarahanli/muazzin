import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Pusula yönü (derece, 0-360, kuzeye göre). Android'in dönüş vektörü sensöründen
/// (MainActivity.kt, "ezan/compass") gelir. Android dışında null: sensör yok.
class CompassService {
  static final Stream<double>? stream =
      (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
          ? const EventChannel('ezan/compass')
              .receiveBroadcastStream()
              .map((e) => (e as num).toDouble())
          : null;
}
