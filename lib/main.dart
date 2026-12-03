import 'package:flutter/material.dart';

import 'l10n/ug.dart';
import 'screens/calendar_screen.dart';
import 'screens/home_screen.dart';
import 'screens/qibla_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/tasbih_screen.dart';
import 'services/notification_service.dart';
import 'state/app_state.dart';
import 'widgets/brand.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  AppState.instance.init(); // arka planda yükler, ekranlar dinler
  runApp(const EzanApp());
}

class EzanApp extends StatelessWidget {
  const EzanApp({super.key});

  ThemeData _theme(Brightness b) {
    final dark = b == Brightness.dark;
    final scheme = ColorScheme.fromSeed(seedColor: Brand.accent, brightness: b);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? const Color(0xFF14110D) : Brand.sand,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Dil, tema veya renk değişince tüm uygulama yeniden çizilir.
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final mode = switch (AppState.instance.settings.themeMode) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        };
        return MaterialApp(
          title: Ug.appName,
          debugShowCheckedModeBanner: false,
          locale: Locale(Ug.lang),
          // Uygurca ve Arapça sağdan sola; Türkçe/İngilizce soldan sağa.
          builder: (context, child) => Directionality(
              textDirection: Ug.rtl ? TextDirection.rtl : TextDirection.ltr, child: child!),
          theme: _theme(Brightness.light),
          darkTheme: _theme(Brightness.dark),
          themeMode: mode,
          home: const Shell(),
        );
      },
    );
  }
}

/// Telefon: alt gezinme çubuğu.
/// Tablet (600-1100 px): yan gezinme rayı.
/// Bilgisayar (1100 px ve üzeri): etiketli geniş yan menü, içerik ortada sınırlı genişlikte.
class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  static const _icons = [
    (Icons.access_time, Icons.access_time_filled),
    (Icons.explore_outlined, Icons.explore),
    (Icons.calendar_month_outlined, Icons.calendar_month),
    (Icons.radio_button_unchecked, Icons.radio_button_checked),
    (Icons.settings_outlined, Icons.settings),
  ];
  static List<String> get _labels => [
    Ug.navTimes,
    Ug.navQibla,
    Ug.navCalendar,
    Ug.navTasbih,
    Ug.navSettings,
  ];

  Widget _page() => switch (_index) {
        0 => const HomeScreen(),
        1 => const QiblaScreen(),
        2 => const CalendarScreen(),
        3 => const TasbihScreen(),
        _ => const SettingsScreen(),
      };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;

      if (w < 600) {
        return Scaffold(
          body: _page(),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              for (var i = 0; i < _labels.length; i++)
                NavigationDestination(
                  icon: Icon(_icons[i].$1),
                  selectedIcon: Icon(_icons[i].$2),
                  label: _labels[i],
                ),
            ],
          ),
        );
      }

      final extended = w >= 1100;
      return Scaffold(
        body: Row(children: [
          NavigationRail(
            extended: extended,
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const AppLogo(size: 44),
                if (extended) ...[
                  const SizedBox(width: 10),
                  Text(Ug.appName,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700)),
                ],
              ]),
            ),
            destinations: [
              for (var i = 0; i < _labels.length; i++)
                NavigationRailDestination(
                  icon: Icon(_icons[i].$1),
                  selectedIcon: Icon(_icons[i].$2),
                  label: Text(_labels[i]),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1280),
                child: _page(),
              ),
            ),
          ),
        ]),
      );
    });
  }
}
