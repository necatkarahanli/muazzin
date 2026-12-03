import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../l10n/ug.dart';
import '../models/prayer_day.dart';
import '../models/settings.dart';
import '../services/prayer_api.dart';
import '../services/silent_service.dart';
import '../services/status_service.dart';
import '../services/sound_service.dart';
import '../state/app_state.dart';
import '../widgets/brand.dart';
import '../widgets/location_picker.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with WidgetsBindingObserver {
  final state = AppState.instance;

  String? _msg;
  bool _busy = false;
  List<String> _bundled = [];

  AppSettings get s => state.settings;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    state.refreshSilentAccess();
    SoundService.bundled().then((l) {
      if (mounted) setState(() => _bundled = l);
    });
  }

  @override
  void dispose() {
    SoundService.stopPreview();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Ayarlardan dönünce "Rahatsız Etmeyin" iznini yeniden kontrol et.
  @override
  void didChangeAppLifecycleState(AppLifecycleState l) {
    if (l == AppLifecycleState.resumed) state.refreshSilentAccess();
  }

  // ---- Konum (giriş gerekmez) ----
  Future<void> _run(Future<void> Function() f) async {
    setState(() {
      _busy = true;
      _msg = null;
    });
    try {
      await f();
    } catch (e) {
      _msg = '$e';
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _useGps() => _run(() async {
        if (!await Geolocator.isLocationServiceEnabled()) throw Ug.locationNeeded;
        var perm = await Geolocator.checkPermission();
        if (perm == LocationPermission.denied) {
          perm = await Geolocator.requestPermission();
        }
        if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
          throw Ug.locationNeeded;
        }
        Position? pos;
        try {
          pos = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.low,
            timeLimit: const Duration(seconds: 20),
          );
        } catch (_) {
          pos = await Geolocator.getLastKnownPosition();
        }
        if (pos == null) throw Ug.gpsFailed;
        await SavedLocation.gps(pos.latitude, pos.longitude, Ug.currentGpsName).save();
        await state.load(force: true);
        _msg = state.error ?? Ug.locationSaved;
      });

  Future<void> _pickedPlace(SavedLocation loc) async {
    await loc.save();
    await state.load(force: true);
    if (mounted) setState(() => _msg = state.error ?? Ug.locationSaved);
  }

  Future<void> _save() async {
    await state.saveSettings();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(Ug.saved)));
    }
  }

  // ---- Küçük yardımcılar ----
  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 6),
        child: Text(title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
      );

  Widget _minutesDrop(String title, int value, List<int> options, ValueChanged<int> on,
          {bool zeroIsOnTime = false}) =>
      ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(title),
        trailing: DropdownButton<int>(
          value: options.contains(value) ? value : options.first,
          items: [
            for (final m in options)
              DropdownMenuItem(
                  value: m, child: Text(m == 0 && zeroIsOnTime ? Ug.onTime : Ug.minutes(m))),
          ],
          onChanged: (v) => setState(() => on(v ?? value)),
        ),
      );

  // ---- Bildirim sesi ----
  // [targets]: tek vakit ya da hepsi.
  Future<void> _chooseSound(List<PrayerPref> targets, String v) async {
    SoundService.stopPreview();
    void apply(String t, String val, String label) {
      for (final p in targets) {
        p.setSound(t, val, label);
      }
      setState(() {});
    }

    if (v == 'default') {
      apply('default', '', '');
    } else if (v == 'pick') {
      final first = targets.first;
      final p = await SoundService.pickFromPhone(
          currentUri: first.soundType == 'uri' ? first.soundValue : null);
      if (p != null) apply('uri', p.uri, p.title);
    } else if (v == 'all') {
      final f = targets.first;
      for (final k in AppSettings.keys) {
        s.pref(k).setSound(f.soundType, f.soundValue, f.soundLabel);
      }
      setState(() {});
    } else if (v.startsWith('raw:')) {
      final n = v.substring(4);
      apply('raw', n, n);
    }
  }

  String _soundLabel(PrayerPref pref) {
    if (pref.soundType == 'default' || pref.soundLabel.isEmpty) return Ug.soundDefault;
    return pref.soundType == 'raw' ? Ug.soundName(pref.soundValue) : pref.soundLabel;
  }

  List<PopupMenuEntry<String>> _soundItems({bool withAll = true}) => [
        PopupMenuItem(value: 'default', child: Text(Ug.soundDefault)),
        if (_bundled.isEmpty)
          PopupMenuItem(enabled: false, child: Text(Ug.soundNoBundled))
        else ...[
          PopupMenuItem(enabled: false, child: Text(Ug.soundBundledHeader)),
          for (final n in _bundled)
            PopupMenuItem(value: 'raw:$n', child: Text(Ug.soundName(n))),
        ],
        PopupMenuItem(value: 'pick', child: Text(Ug.soundPickPhone)),
        if (withAll) ...[
          const PopupMenuDivider(),
          PopupMenuItem(value: 'all', child: Text(Ug.soundApplyAll)),
        ],
      ];

  Widget _soundRow(PrayerPref pref) {
    final label = _soundLabel(pref);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(Ug.sound),
      subtitle: Text(label),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(
          tooltip: Ug.soundPreview,
          icon: const Icon(Icons.play_arrow),
          onPressed: () => SoundService.preview(pref.soundType, pref.soundValue),
        ),
        IconButton(
          tooltip: Ug.soundStop,
          icon: const Icon(Icons.stop),
          onPressed: SoundService.stopPreview,
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (v) => _chooseSound([pref], v),
          itemBuilder: (_) => _soundItems(),
        ),
      ]),
    );
  }

  // ---- Tüm vakitler için tek kart ----
  Widget _allCard() {
    final prefs = [for (final k in AppSettings.keys) s.pref(k)];
    final allNotify = prefs.every((p) => p.notify);
    final withSilent = [for (final k in AppSettings.keys) if (k != 'gunes') s.pref(k)];
    final allSilent = withSilent.every((p) => p.silent);
    final first = prefs.first;
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.5),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(Ug.allCardTitle,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(Ug.allCardHint, style: Theme.of(context).textTheme.bodySmall),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(Ug.allNotify),
            value: allNotify,
            onChanged: (v) => setState(() {
              for (final p in prefs) {
                p.notify = v;
              }
            }),
          ),
          _minutesDrop(Ug.leadBefore, first.lead, const [0, 5, 10, 15, 20, 30], (v) {
            for (final p in prefs) {
              p.lead = v;
            }
          }, zeroIsOnTime: true),
          if (SoundService.supported)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(Ug.sound),
              subtitle: Text(prefs.every((p) => p.soundType == first.soundType && p.soundValue == first.soundValue)
                  ? _soundLabel(first)
                  : '—'),
              trailing: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (v) => _chooseSound(prefs, v),
                itemBuilder: (_) => _soundItems(withAll: false),
              ),
            ),
          if (SilentService.supported)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(Ug.allSilent),
              value: allSilent,
              onChanged: (v) => setState(() {
                for (final p in withSilent) {
                  p.silent = v;
                }
              }),
            ),
        ]),
      ),
    );
  }

  Widget _prayerTile(String key) {
    final pref = s.pref(key);
    final name = PrayerDay.prayerNames[key]!;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        shape: const Border(),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text([
          if (pref.notify) Ug.notifyThis,
          if (pref.silent) Ug.silentSection,
        ].join(' · ')),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(Ug.notifyThis),
                value: pref.notify,
                onChanged: (v) => setState(() => pref.notify = v),
              ),
              if (pref.notify)
                _minutesDrop(Ug.leadBefore, pref.lead, const [0, 5, 10, 15, 20, 30],
                    (v) => pref.lead = v,
                    zeroIsOnTime: true),
              if (pref.notify && SoundService.supported) _soundRow(pref),
              if (key != 'gunes') ...[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.silentThis),
                  value: pref.silent,
                  onChanged: (v) => setState(() => pref.silent = v),
                ),
                if (pref.silent)
                  _minutesDrop(Ug.silentDuration, pref.silentMinutes,
                      const [10, 15, 20, 30, 45, 60], (v) => pref.silentMinutes = v),
              ],
            ]),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final iosNoSilent = !SilentService.supported;
    return Scaffold(
      appBar: BrandAppBar(title: Ug.settings),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListenableBuilder(
            listenable: state,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_busy) const LinearProgressIndicator(),

                // ---- Görünüm: dil, tema, renk (hemen uygulanır) ----
                _section(Ug.appearance),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.language),
                  trailing: DropdownButton<String>(
                    value: s.lang,
                    items: [
                      for (final l in Ug.languages)
                        DropdownMenuItem(value: l, child: Text(Ug.languageNames[l]!)),
                    ],
                    onChanged: (v) {
                      if (v != null) state.setLanguage(v);
                    },
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.themeMode),
                  trailing: DropdownButton<String>(
                    value: s.themeMode,
                    items: [
                      DropdownMenuItem(value: 'system', child: Text(Ug.themeSystem)),
                      DropdownMenuItem(value: 'light', child: Text(Ug.themeLight)),
                      DropdownMenuItem(value: 'dark', child: Text(Ug.themeDark)),
                    ],
                    onChanged: (v) {
                      if (v != null) state.setThemeMode(v);
                    },
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.accentColor),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    for (var i = 0; i < Brand.accents.length; i++)
                      GestureDetector(
                        onTap: () => state.setAccent(i),
                        child: Container(
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: Brand.accents[i],
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: s.accent == i
                                  ? Theme.of(context).colorScheme.onSurface
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                  ]),
                ),

                // ---- Konum ----
                _section(Ug.locationSection),
                if (state.cityName.isNotEmpty)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.place, color: Theme.of(context).colorScheme.primary),
                    title: Text(state.cityName),
                  ),
                Text(Ug.locationHint),
                const SizedBox(height: 8),
                LocationPicker(onPicked: _pickedPlace),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _useGps,
                  icon: const Icon(Icons.my_location),
                  label: Text(Ug.useGps),
                ),
                if (_msg != null)
                  Padding(padding: const EdgeInsets.only(top: 8), child: Text(_msg!)),
                const SizedBox(height: 6),
                Text(Ug.sourceNote, style: Theme.of(context).textTheme.bodySmall),

                // ---- Her vakit için ayrı ayar ----
                const SizedBox(height: 12),
                const OrnamentBand(height: 18),
                _section(Ug.notifications),
                _allCard(),
                for (final k in AppSettings.keys) _prayerTile(k),

                // ---- Cuma ----
                _section(Ug.fridaySection),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.fridayReminder),
                  value: s.fridayReminder,
                  onChanged: (v) => setState(() => s.fridayReminder = v),
                ),
                if (s.fridayReminder)
                  _minutesDrop(Ug.fridayLead, s.fridayLead, const [15, 30, 45, 60, 90, 120],
                      (v) => s.fridayLead = v),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.fridaySilent),
                  value: s.fridaySilent,
                  onChanged: (v) => setState(() => s.fridaySilent = v),
                ),
                if (s.fridaySilent)
                  _minutesDrop(Ug.silentDuration, s.fridaySilentMinutes,
                      const [30, 45, 60, 75, 90], (v) => s.fridaySilentMinutes = v),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.kahfReminder),
                  value: s.kahf,
                  onChanged: (v) => setState(() => s.kahf = v),
                ),
                if (s.kahf)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(Ug.kahfAfter),
                    trailing: DropdownButton<int>(
                      value: const [0, 15, 30, 45, 60, 90].contains(s.kahfAfter) ? s.kahfAfter : 30,
                      items: [
                        for (final m in const [0, 15, 30, 45, 60, 90])
                          DropdownMenuItem(value: m, child: Text(Ug.minutes(m))),
                      ],
                      onChanged: (v) => setState(() => s.kahfAfter = v ?? 30),
                    ),
                  ),

                // ---- Sessiz mod izni ----
                _section(Ug.silentSection),
                if (iosNoSilent)
                  Text(Ug.silentIosNote)
                else
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      state.silentAccess ? Icons.check_circle : Icons.warning_amber,
                      color: state.silentAccess ? Theme.of(context).colorScheme.primary : Brand.ochre,
                    ),
                    title: Text(state.silentAccess ? Ug.silentGranted : Ug.silentNeedAccess),
                    trailing: state.silentAccess
                        ? null
                        : FilledButton.tonal(
                            onPressed: SilentService.openAccessSettings,
                            child: Text(Ug.silentGrant),
                          ),
                  ),

                // ---- Bildirim çubuğu satırı ve ana ekran widget'ı ----
                if (StatusService.supported) ...[
                  _section(Ug.statusSection),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(Ug.statusNotif),
                    subtitle: Text(Ug.statusNotifHint),
                    value: s.statusNotif,
                    onChanged: (v) => setState(() => s.statusNotif = v),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FilledButton.tonalIcon(
                      icon: const Icon(Icons.widgets_outlined),
                      label: Text(Ug.widgetAdd),
                      onPressed: () async {
                        final ok = await StatusService.pinWidget();
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(ok ? Ug.widgetRequested : Ug.widgetManual)));
                      },
                    ),
                  ),
                ],

                // ---- Oruç ----
                _section(Ug.fastingSection),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.whiteDays),
                  value: s.whiteDays,
                  onChanged: (v) => setState(() => s.whiteDays = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.monThu),
                  value: s.monThu,
                  onChanged: (v) => setState(() => s.monThu = v),
                ),
                _minutesDrop(Ug.sahurAlert, s.sahurLead, const [10, 20, 30, 45, 60, 90],
                    (v) => s.sahurLead = v),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.eveningBefore),
                  trailing: DropdownButton<int>(
                    value: s.eveningHour,
                    items: const [19, 20, 21, 22]
                        .map((h) => DropdownMenuItem(value: h, child: Text('$h:00')))
                        .toList(),
                    onChanged: (v) => setState(() => s.eveningHour = v ?? 21),
                  ),
                ),

                // ---- Ramazan ----
                _section(Ug.ramadanSection),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(Ug.ramadanAlerts),
                  value: s.ramadanAlerts,
                  onChanged: (v) => setState(() => s.ramadanAlerts = v),
                ),
                if (s.ramadanAlerts)
                  _minutesDrop(Ug.iftarLead, s.iftarLead, const [0, 5, 10, 15, 30],
                      (v) => s.iftarLead = v,
                      zeroIsOnTime: true),

                const SizedBox(height: 24),
                FilledButton.icon(
                    onPressed: _save, icon: const Icon(Icons.check), label: Text(Ug.save)),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
