/// Çok dilli metinler: Uygurca, Türkçe, İngilizce, Arapça.
/// Dil değişince [Ug.lang] ayarlanır ve uygulama yeniden çizilir.
/// NOT: Çevirileri ana dili olan biri gözden geçirmeli (özellikle Uygurca).
class Ug {
  Ug._();

  /// 'ug' | 'tr' | 'en' | 'ar'
  static String lang = 'ug';
  static bool get rtl => lang == 'ug' || lang == 'ar';
  static const languages = ['ug', 'tr', 'en', 'ar'];
  static const languageNames = {'ug': 'ئۇيغۇرچە', 'tr': 'Türkçe', 'en': 'English', 'ar': 'العربية'};

  static String _t(String k) => _all[lang]?[k] ?? _all['ug']![k] ?? k;
  static List<String> _list(String k) => (_lists[lang]?[k] ?? _lists['ug']![k]!).split('|');
  static String _f(String k, Map<String, Object> args) {
    var s = _fall[lang]?[k] ?? _fall['ug']![k] ?? k;
    args.forEach((a, v) => s = s.replaceAll('{$a}', '$v'));
    return s;
  }

  static String get appName => _t('appName');
  static String get friday => _t('friday');
  static String get navTimes => _t('navTimes');
  static String get navQibla => _t('navQibla');
  static String get navCalendar => _t('navCalendar');
  static String get navTasbih => _t('navTasbih');
  static String get navSettings => _t('navSettings');
  static String get whiteDayFast => _t('whiteDayFast');
  static String get location => _t('location');
  static String get nextPrayer => _t('nextPrayer');
  static String get upcomingFasts => _t('upcomingFasts');
  static String get needSetup => _t('needSetup');
  static String get locationSection => _t('locationSection');
  static String get locationHint => _t('locationHint');
  static String get useGps => _t('useGps');
  static String get locationSaved => _t('locationSaved');
  static String get currentGpsName => _t('currentGpsName');
  static String get sourceNote => _t('sourceNote');
  static String get noInternet => _t('noInternet');
  static String get regionLabel => _t('regionLabel');
  static String get districtLabel => _t('districtLabel');
  static String get countryPick => _t('countryPick');
  static String get listLoading => _t('listLoading');
  static String get listFailed => _t('listFailed');
  static String get pickCountryFirst => _t('pickCountryFirst');
  static String get pickRegionFirst => _t('pickRegionFirst');
  static String get useThisPlace => _t('useThisPlace');
  static String get gpsFailed => _t('gpsFailed');
  static String get todayPrayed => _t('todayPrayed');
  static String get todayPrayedHint => _t('todayPrayedHint');
  static String get makruhTitle => _t('makruhTitle');
  static String get makruhSunrise => _t('makruhSunrise');
  static String get makruhNoon => _t('makruhNoon');
  static String get makruhSunset => _t('makruhSunset');
  static String get qiblaTitle => _t('qiblaTitle');
  static String get qiblaHint => _t('qiblaHint');
  static String get qiblaAligned => _t('qiblaAligned');
  static String get locationNeeded => _t('locationNeeded');
  static String get retry => _t('retry');
  static String get noCompass => _t('noCompass');
  static String get calibrate => _t('calibrate');
  static String get north => _t('north');
  static String get tasbihTitle => _t('tasbihTitle');
  static String get tasbihTarget => _t('tasbihTarget');
  static String get tasbihFree => _t('tasbihFree');
  static String get tasbihReset => _t('tasbihReset');
  static String get tasbihDone => _t('tasbihDone');
  static String get tasbihTap => _t('tasbihTap');
  static String get calendarTitle => _t('calendarTitle');
  static String get monthTable => _t('monthTable');
  static String get legendWhite => _t('legendWhite');
  static String get legendMonThu => _t('legendMonThu');
  static String get colDate => _t('colDate');
  static String get settings => _t('settings');
  static String get notifications => _t('notifications');
  static String get notifyThis => _t('notifyThis');
  static String get leadBefore => _t('leadBefore');
  static String get onTime => _t('onTime');
  static String get silentThis => _t('silentThis');
  static String get silentDuration => _t('silentDuration');
  static String get sound => _t('sound');
  static String get soundDefault => _t('soundDefault');
  static String get soundPickPhone => _t('soundPickPhone');
  static String get soundPreview => _t('soundPreview');
  static String get soundStop => _t('soundStop');
  static String get soundApplyAll => _t('soundApplyAll');
  static String get soundNoBundled => _t('soundNoBundled');
  static String get soundAndroidOnly => _t('soundAndroidOnly');
  static String get soundBundledHeader => _t('soundBundledHeader');
  static String get fridaySection => _t('fridaySection');
  static String get fridayReminder => _t('fridayReminder');
  static String get fridayLead => _t('fridayLead');
  static String get fridaySilent => _t('fridaySilent');
  static String get fridayTitle => _t('fridayTitle');
  static String get fridayNow => _t('fridayNow');
  static String get silentSection => _t('silentSection');
  static String get silentNeedAccess => _t('silentNeedAccess');
  static String get silentGrant => _t('silentGrant');
  static String get silentGranted => _t('silentGranted');
  static String get silentIosNote => _t('silentIosNote');
  static String get statusSection => _t('statusSection');
  static String get statusNotif => _t('statusNotif');
  static String get statusNotifHint => _t('statusNotifHint');
  static String get widgetAdd => _t('widgetAdd');
  static String get widgetManual => _t('widgetManual');
  static String get widgetRequested => _t('widgetRequested');
  static String get statusOpenApp => _t('statusOpenApp');
  static String get fridayShort => _t('fridayShort');
  static String get fastingSection => _t('fastingSection');
  static String get whiteDays => _t('whiteDays');
  static String get monThu => _t('monThu');
  static String get sahurAlert => _t('sahurAlert');
  static String get eveningBefore => _t('eveningBefore');
  static String get ramadanSection => _t('ramadanSection');
  static String get ramadanAlerts => _t('ramadanAlerts');
  static String get iftarLead => _t('iftarLead');
  static String get ramadanFast => _t('ramadanFast');
  static String get notifIftarTitle => _t('notifIftarTitle');
  static String get save => _t('save');
  static String get saved => _t('saved');
  static String get chPrayer => _t('chPrayer');
  static String get chFasting => _t('chFasting');
  static String get notifPrayerTitle => _t('notifPrayerTitle');
  static String get notifTomorrowFastTitle => _t('notifTomorrowFastTitle');
  static String get notifSahurTitle => _t('notifSahurTitle');
  static String get allCardTitle => _t('allCardTitle');
  static String get allCardHint => _t('allCardHint');
  static String get allNotify => _t('allNotify');
  static String get allSilent => _t('allSilent');
  static String get kahfReminder => _t('kahfReminder');
  static String get kahfAfter => _t('kahfAfter');
  static String get kahfTitle => _t('kahfTitle');
  static String get kahfBody => _t('kahfBody');
  static String get appearance => _t('appearance');
  static String get themeMode => _t('themeMode');
  static String get themeSystem => _t('themeSystem');
  static String get themeLight => _t('themeLight');
  static String get themeDark => _t('themeDark');
  static String get accentColor => _t('accentColor');
  static String get language => _t('language');
  static String get defaultCityName => _t('defaultCityName');
  static String get snd_ezan_uyghur => _t('snd_ezan_uyghur');
  static String get snd_ezan_chiraylik => _t('snd_ezan_chiraylik');
  static String get snd_ezan_qelib => _t('snd_ezan_qelib');
  static String get snd_ezan_kabe => _t('snd_ezan_kabe');
  static String get snd_ezan_abdussamed => _t('snd_ezan_abdussamed');
  static String get qiblaLastKnown => _t('qiblaLastKnown');
  static String get monFast => _t('monFast');
  static String get thuFast => _t('thuFast');
  static String get whiteAndMon => _t('whiteAndMon');
  static String get whiteAndThu => _t('whiteAndThu');
  static String get loadFailed => _t('loadFailed');

  // ---- Listeler ----
  /// Anahtarlar PrayerDay.prayerKeys ile aynı.
  static Map<String, String> get prayerNames {
    final l = _list('prayerNames');
    return {'imsak': l[0], 'gunes': l[1], 'ogle': l[2], 'ikindi': l[3], 'aksam': l[4], 'yatsi': l[5]};
  }

  static List<String> get weekdays => _list('weekdays');
  static List<String> get weekdaysShort => _list('weekdaysShort');
  static List<String> get gregorianMonths => _list('gregorianMonths');
  static List<String> get hijriMonths => _list('hijriMonths');

  static String weekday(DateTime d) => weekdays[d.weekday - 1];
  static String gregorian(DateTime d) => '${d.day} ${gregorianMonths[d.month - 1]} ${d.year}';
  static String gregorianWithDay(DateTime d) => '${gregorian(d)}${rtl ? '،' : ','} ${weekday(d)}';
  static String monthYear(DateTime d) => '${gregorianMonths[d.month - 1]} ${d.year}';
  static String hijri(int day, int month, int year) =>
      '$day ${hijriMonths[(month - 1).clamp(0, 11)]} $year';
  static String hijriMonthName(int month) => hijriMonths[(month - 1).clamp(0, 11)];

  static String monThuFast(DateTime d) => d.weekday == DateTime.monday ? monFast : thuFast;
  static String whiteAndMonThu(DateTime d) => d.weekday == DateTime.monday ? whiteAndMon : whiteAndThu;

  static String todayFast(String label) => _f('todayFast', {'label': label});
  static String remaining(int h, int m) =>
      h > 0 ? _f('remaining_h', {'h': h, 'm': m}) : _f('remaining_m', {'m': m});
  static String qiblaDegrees(int d) => _f('qiblaDegrees', {'d': d});
  static String qiblaDistance(int km) => _f('qiblaDistance', {'km': km});
  static String minutes(int m) => _f('minutes', {'m': m});
  static String fridayBefore(int m) => _f('fridayBefore', {'m': m});
  static String notifIftarBody(int lead) =>
      lead == 0 ? _f('ifBody0', {}) : _f('ifBodyN', {'lead': lead});
  static String notifPrayerBody(String name, int lead) =>
      lead == 0 ? _f('prBody0', {'name': name}) : _f('prBodyN', {'name': name, 'lead': lead});
  static String notifTomorrowFastBody(String label) => _f('tomBody', {'label': label});
  static String notifSahurBody(String label, int lead) =>
      _f('sahBody', {'label': label, 'lead': lead});

  /// Gömülü ezan dosyasının (res/raw adı) görünen adı.
  static String soundName(String raw) => _all[lang]?['snd_$raw'] ?? _all['ug']!['snd_$raw'] ?? raw;

  static String loadFailed(Object e) {
    final t = '$e';
    final net = t.contains('SocketException') ||
        t.contains('ClientException') ||
        t.contains('TimeoutException') ||
        t.contains('Failed host lookup');
    if (net) return noInternet;
    return '${_t('loadFailed')} ${t.length > 160 ? t.substring(0, 160) : t}';
  }
}

const Map<String, Map<String, String>> _all = {
  'ug': {
    'appName': 'مۇئەززىن',
    'friday': 'جۈمە نامىزى',
    'navTimes': 'ۋاقىتلار',
    'navQibla': 'قىبلە',
    'navCalendar': 'كالېندار',
    'navTasbih': 'تەسبىھ',
    'navSettings': 'تەڭشەك',
    'whiteDayFast': 'ئاق كۈن روزىسى',
    'location': 'ئورنى',
    'nextPrayer': 'كېيىنكى ۋاقىت',
    'upcomingFasts': 'يېقىنلاشقان روزا كۈنلىرى',
    'needSetup': 'باشلاش ئۈچۈن «تەڭشەك»تىن ئورنىڭىزنى تاللاڭ.',
    'locationSection': 'ئورۇن',
    'locationHint': 'دۆلەت، ۋىلايەت ۋە رايوننى تاللاڭ؛ ياكى GPS ئارقىلىق ئېنىقلاڭ.',
    'useGps': 'ھازىرقى ئورنۇمنى ئىشلىتىش',
    'locationSaved': 'ئورۇن ساقلاندى',
    'currentGpsName': 'ھازىرقى ئورۇن',
    'sourceNote': 'ۋاقىتلار دىيانەت جەدۋىلىدىن ئېلىنىدۇ. GPS تاللانسا ھېسابلاش ئۇسۇلى ئىشلىتىلىدۇ (1-2 مىنۇت پەرق بولۇشى مۇمكىن).',
    'noInternet': 'ئىنتېرنېت ئۇلىنىشى يوق ياكى مۇلازىمېتىرغا ئۇلانغىلى بولمىدى. ئىنتېرنېتنى تەكشۈرۈپ قايتا سىناڭ.',
    'regionLabel': 'ۋىلايەت / چوڭ شەھەر',
    'districtLabel': 'رايون / ناھىيە',
    'countryPick': 'دۆلەت',
    'listLoading': 'تىزىملىك يۈكلىنىۋاتىدۇ...',
    'listFailed': 'تىزىملىكنى يۈكلىگىلى بولمىدى',
    'pickCountryFirst': 'ئاۋۋال دۆلەتنى تاللاڭ',
    'pickRegionFirst': 'ئاۋۋال ۋىلايەتنى تاللاڭ',
    'useThisPlace': 'مۇشۇ ئورۇننى ئىشلىتىش',
    'gpsFailed': 'ئورۇننى ئېنىقلىغىلى بولمىدى',
    'todayPrayed': 'بۈگۈنكى نامازلار',
    'todayPrayedHint': 'ئوقۇغان نامازلىرىڭىزنى بەلگىلەڭ',
    'makruhTitle': 'ناماز ئوقۇش مەكرۇھ ۋاقىتلار (تەخمىنىي)',
    'makruhSunrise': 'قۇياش چىققاندىن كېيىن',
    'makruhNoon': 'چۈش ۋاقتى (ئىستىۋا)',
    'makruhSunset': 'قۇياش پېتىشتىن بۇرۇن',
    'qiblaTitle': 'قىبلە يۆنىلىشى',
    'qiblaHint': 'تېلېفونىڭىزنى تەكشى تۇتۇڭ. كەبە بەلگىسى ئۈستىگە كەلگەندە قىبلىگە قارىغان بولىسىز.',
    'qiblaAligned': 'قىبلىگە توغرا',
    'locationNeeded': 'قىبلىنى ھېسابلاش ئۈچۈن ئورۇن ئىجازىتى كېرەك.',
    'retry': 'قايتا سىناش',
    'noCompass': 'بۇ ئۈسكۈنىدە كومپاس سېزىمچانلىقى يوق. يۇقىرىدىكى دەرىجىنى كومپاسقا ئىشلىتىڭ.',
    'calibrate': 'كومپاسنى توغرىلاش ئۈچۈن تېلېفوننى «8» شەكلىدە ئايلاندۇرۇڭ.',
    'north': 'ش',
    'tasbihTitle': 'تەسبىھ',
    'tasbihTarget': 'نىشان',
    'tasbihFree': 'چەكسىز',
    'tasbihReset': 'نۆلگە قايتۇرۇش',
    'tasbihDone': 'نىشانغا يەتتى',
    'tasbihTap': 'ساناش ئۈچۈن چېكىڭ',
    'calendarTitle': 'كالېندار',
    'monthTable': 'ئايلىق ۋاقىتلار جەدۋىلى',
    'legendWhite': 'ئاق كۈن',
    'legendMonThu': 'دۈشەنبە / پەيشەنبە',
    'colDate': 'چېسلا',
    'settings': 'تەڭشەك',
    'notifications': 'ناماز ئۇقتۇرۇشلىرى',
    'notifyThis': 'ئۇقتۇرۇش',
    'leadBefore': 'ۋاقىتتىن بۇرۇن ئاگاھلاندۇرۇش',
    'onTime': 'ۋاقتىدا',
    'silentThis': 'ناماز ۋاقتىدا تېلېفوننى جىمجىت قىلىش',
    'silentDuration': 'جىمجىت تۇرۇش ۋاقتى',
    'sound': 'ئۇقتۇرۇش ئاۋازى',
    'soundDefault': 'كۆڭۈلدىكى ئاۋاز',
    'soundPickPhone': 'تېلېفوندىن تاللاش',
    'soundPreview': 'سىناپ ئاڭلاش',
    'soundStop': 'توختىتىش',
    'soundApplyAll': 'بارلىق ۋاقىتقا قوللىنىش',
    'soundNoBundled': 'ئەزان ئاۋازى ئۇلانمىغان. ئاۋاز ھۆججىتىنى android_native/res/raw ئىچىگە قويۇڭ.',
    'soundAndroidOnly': 'ئاۋاز تاللاش پەقەت Android دا قوللىنىدۇ.',
    'soundBundledHeader': 'ئەزان ئاۋازلىرى',
    'fridaySection': 'جۈمە نامىزى',
    'fridayReminder': 'جۈمە نامىزىدىن بۇرۇن ئەسكەرتىش',
    'fridayLead': 'قانچىلىك بۇرۇن ئەسكەرتىش',
    'fridaySilent': 'جۈمە نامىزىدا جىمجىت قىلىش',
    'fridayTitle': 'جۈمە نامىزى',
    'fridayNow': 'جۈمە ناماز ۋاقتى كىردى',
    'silentSection': 'جىمجىت ھالەت',
    'silentNeedAccess': 'جىمجىت ھالەت ئۈچۈن «ئاۋارە قىلماڭ» (Do Not Disturb) ئىجازىتى كېرەك.',
    'silentGrant': 'ئىجازەت بېرىش',
    'silentGranted': 'ئىجازەت بېرىلگەن',
    'silentIosNote': 'iPhone دا ئاپتوماتىك جىمجىت قىلىش قوللىمايدۇ.',
    'statusSection': 'ئۇقتۇرۇش يولى ۋە ۋىجېت',
    'statusNotif': 'ئۇقتۇرۇش يولىدا بارلىق ناماز ۋاقىتلىرىنى كۆرسىتىش',
    'statusNotifHint': 'ئۈستىدىن تارتقاندا ئالتە ۋاقىت بىر قۇردا كۆرۈنىدۇ.',
    'widgetAdd': 'ئاساسىي ئېكرانغا ۋىجېت قوشۇش',
    'widgetManual': 'ئاساسىي ئېكراننى ئۇزۇن بېسىپ «ۋىجېت» دىن «مۇئەززىن» نى تاللاڭ.',
    'widgetRequested': 'ۋىجېت قوشۇش ئىلتىماسى يوللاندى',
    'statusOpenApp': 'ۋاقىتلارنى يېڭىلاش ئۈچۈن ئەپنى ئېچىڭ',
    'fridayShort': 'جۈمە',
    'fastingSection': 'روزا ئەسكەرتىشلىرى',
    'whiteDays': 'ئاق كۈن روزىسى (ھىجرىيە 13-14-15)',
    'monThu': 'دۈشەنبە / پەيشەنبە روزىسى',
    'sahurAlert': 'سەھەرلىك ئاگاھلاندۇرۇشى (بامداتتىن بۇرۇن)',
    'eveningBefore': 'ئالدىنقى كۈنى كەچتە ئەسكەرتىش',
    'ramadanSection': 'رامىزان',
    'ramadanAlerts': 'رامىزان ئەسكەرتىشى (سەھەرلىك ۋە ئىپتار)',
    'iftarLead': 'ئىپتاردىن بۇرۇن ئەسكەرتىش',
    'ramadanFast': 'رامىزان روزىسى',
    'notifIftarTitle': 'ئىپتار ۋاقتى',
    'save': 'ساقلاش',
    'saved': 'ساقلاندى',
    'chPrayer': 'ناماز ۋاقىتلىرى',
    'chFasting': 'روزا ئەسكەرتىشلىرى',
    'notifPrayerTitle': 'ناماز ۋاقتى',
    'notifTomorrowFastTitle': 'ئەتە روزا كۈنى',
    'notifSahurTitle': 'سەھەرلىك ۋاقتى',
    'allCardTitle': 'بارلىق ۋاقىتلار ئۈچۈن',
    'allCardHint': 'بۇ يەردىكى ئۆزگەرتىش ئالتە ۋاقىتنىڭ ھەممىسىگە قوللىنىلىدۇ. تۆۋەندە ھەر بىر ۋاقىتنى ئايرىم تەڭشىيەلەيسىز.',
    'allNotify': 'بارلىق ۋاقىتتا ئۇقتۇرۇش',
    'allSilent': 'بارلىق ۋاقىتتا جىمجىت قىلىش',
    'kahfReminder': 'جۈمە كۈنى سۈرە كەھف ئەسكەرتىشى',
    'kahfAfter': 'قۇياش چىققاندىن كېيىن',
    'kahfTitle': 'سۈرە كەھف',
    'kahfBody': 'بۈگۈن جۈمە: سۈرە كەھفنى ئوقۇدىڭىزمۇ؟',
    'appearance': 'كۆرۈنۈش',
    'themeMode': 'تېما',
    'themeSystem': 'سىستېما',
    'themeLight': 'يورۇق',
    'themeDark': 'قاراڭغۇ',
    'accentColor': 'رەڭ',
    'language': 'تىل',
    'defaultCityName': 'ئىستانبۇل',
    'snd_ezan_uyghur': 'ئۇيغۇرچە ئەزان',
    'snd_ezan_chiraylik': 'دۇنيادىكى ئەڭ چىرايلىق ئەزان',
    'snd_ezan_qelib': 'قەلبكە تەسىر قىلىدىغان ئەزان',
    'snd_ezan_kabe': 'كەبە ئەزىنى',
    'snd_ezan_abdussamed': 'ئابدۇلباسىت ئابدۇسسامەد (ئەرەبچە ۋە مەنا)',
    'qiblaLastKnown': 'ئاخىرقى مەلۇم ئورۇنغا ئاساسەن كۆرسىتىلدى',
    'monFast': 'دۈشەنبە روزىسى',
    'thuFast': 'پەيشەنبە روزىسى',
    'whiteAndMon': 'ئاق كۈن ۋە دۈشەنبە روزىسى',
    'whiteAndThu': 'ئاق كۈن ۋە پەيشەنبە روزىسى',
    'loadFailed': 'ۋاقىتلارنى ئالغىلى بولمىدى.',
  },
  'tr': {
    'appName': 'Müezzin',
    'friday': 'Cuma namazı',
    'navTimes': 'Vakitler',
    'navQibla': 'Kıble',
    'navCalendar': 'Takvim',
    'navTasbih': 'Zikirmatik',
    'navSettings': 'Ayarlar',
    'whiteDayFast': 'Beyaz gün orucu',
    'location': 'Konum',
    'nextPrayer': 'Sıradaki vakit',
    'upcomingFasts': 'Yaklaşan oruç günleri',
    'needSetup': 'Başlamak için «Ayarlar»dan konumunuzu seçin.',
    'locationSection': 'Konum',
    'locationHint': 'Ülke, şehir ve ilçeyi seçin; ya da GPS ile bulun.',
    'useGps': 'Şu anki konumumu kullan',
    'locationSaved': 'Konum kaydedildi',
    'currentGpsName': 'Şu anki konum',
    'sourceNote': 'Vakitler Diyanet tablosundan alınır. GPS seçilirse hesaplama yöntemi kullanılır (1-2 dk fark olabilir).',
    'noInternet': 'İnternet bağlantısı yok veya sunucuya ulaşılamadı. İnterneti kontrol edip tekrar deneyin.',
    'regionLabel': 'Şehir / il',
    'districtLabel': 'İlçe',
    'countryPick': 'Ülke',
    'listLoading': 'Liste yükleniyor...',
    'listFailed': 'Liste yüklenemedi',
    'pickCountryFirst': 'Önce ülkeyi seçin',
    'pickRegionFirst': 'Önce şehri seçin',
    'useThisPlace': 'Bu yeri kullan',
    'gpsFailed': 'Konum belirlenemedi',
    'todayPrayed': 'Bugünkü namazlar',
    'todayPrayedHint': 'Kıldığınız namazları işaretleyin',
    'makruhTitle': 'Namaz kılınması mekruh vakitler (tahmini)',
    'makruhSunrise': 'Güneş doğduktan sonra',
    'makruhNoon': 'Öğle vakti (istiva)',
    'makruhSunset': 'Güneş batmadan önce',
    'qiblaTitle': 'Kıble yönü',
    'qiblaHint': 'Telefonu düz tutun. Kabe işareti üstteki oka gelince kıbleye bakıyorsunuz.',
    'qiblaAligned': 'Kıbleye dönüksünüz',
    'locationNeeded': 'Kıbleyi hesaplamak için konum izni gerekir.',
    'retry': 'Tekrar dene',
    'noCompass': 'Bu cihazda pusula sensörü yok. Yukarıdaki dereceyi pusulayla kullanın.',
    'calibrate': 'Pusulayı ayarlamak için telefonu «8» şeklinde döndürün.',
    'north': 'K',
    'tasbihTitle': 'Zikirmatik',
    'tasbihTarget': 'Hedef',
    'tasbihFree': 'Sınırsız',
    'tasbihReset': 'Sıfırla',
    'tasbihDone': 'Hedefe ulaşıldı',
    'tasbihTap': 'Saymak için dokunun',
    'calendarTitle': 'Takvim',
    'monthTable': 'Aylık vakit tablosu',
    'legendWhite': 'Beyaz gün',
    'legendMonThu': 'Pazartesi / Perşembe',
    'colDate': 'Tarih',
    'settings': 'Ayarlar',
    'notifications': 'Namaz bildirimleri',
    'notifyThis': 'Bildirim',
    'leadBefore': 'Vakitten önce uyar',
    'onTime': 'Vaktinde',
    'silentThis': 'Namaz vaktinde telefonu sessize al',
    'silentDuration': 'Sessiz kalma süresi',
    'sound': 'Bildirim sesi',
    'soundDefault': 'Varsayılan ses',
    'soundPickPhone': 'Telefondan seç',
    'soundPreview': 'Dinle',
    'soundStop': 'Durdur',
    'soundApplyAll': 'Tüm vakitlere uygula',
    'soundNoBundled': 'Gömülü ezan sesi yok. Ses dosyalarını android_native/res/raw klasörüne koyun.',
    'soundAndroidOnly': 'Ses seçimi yalnızca Android\'de desteklenir.',
    'soundBundledHeader': 'Ezan sesleri',
    'fridaySection': 'Cuma namazı',
    'fridayReminder': 'Cuma namazından önce hatırlat',
    'fridayLead': 'Ne kadar önce hatırlatılsın',
    'fridaySilent': 'Cuma namazında sessize al',
    'fridayTitle': 'Cuma namazı',
    'fridayNow': 'Cuma namazı vakti girdi',
    'silentSection': 'Sessiz mod',
    'silentNeedAccess': 'Sessiz mod için «Rahatsız Etmeyin» (Do Not Disturb) izni gerekir.',
    'silentGrant': 'İzin ver',
    'silentGranted': 'İzin verildi',
    'silentIosNote': 'iPhone\'da otomatik sessize alma desteklenmez.',
    'statusSection': 'Bildirim çubuğu ve widget',
    'statusNotif': 'Bildirim çubuğunda tüm namaz vakitlerini göster',
    'statusNotifHint': 'Çubuğu aşağı çekince altı vakit tek satırda görünür.',
    'widgetAdd': 'Ana ekrana widget ekle',
    'widgetManual': 'Ana ekrana uzun basın, «Widget»lardan «Müezzin»i seçin.',
    'widgetRequested': 'Widget ekleme isteği gönderildi',
    'statusOpenApp': 'Vakitleri yenilemek için uygulamayı açın',
    'fridayShort': 'Cuma',
    'fastingSection': 'Oruç hatırlatıcıları',
    'whiteDays': 'Beyaz gün orucu (Hicri 13-14-15)',
    'monThu': 'Pazartesi / Perşembe orucu',
    'sahurAlert': 'Sahur uyarısı (imsaktan önce)',
    'eveningBefore': 'Bir önceki akşam hatırlat',
    'ramadanSection': 'Ramazan',
    'ramadanAlerts': 'Ramazan hatırlatıcısı (sahur ve iftar)',
    'iftarLead': 'İftardan önce hatırlat',
    'ramadanFast': 'Ramazan orucu',
    'notifIftarTitle': 'İftar vakti',
    'save': 'Kaydet',
    'saved': 'Kaydedildi',
    'chPrayer': 'Namaz vakitleri',
    'chFasting': 'Oruç hatırlatıcıları',
    'notifPrayerTitle': 'Namaz vakti',
    'notifTomorrowFastTitle': 'Yarın oruç günü',
    'notifSahurTitle': 'Sahur vakti',
    'allCardTitle': 'Tüm vakitler için',
    'allCardHint': 'Buradaki değişiklik altı vaktin hepsine uygulanır. Aşağıdan her vakti ayrı da ayarlayabilirsiniz.',
    'allNotify': 'Tüm vakitlerde bildirim',
    'allSilent': 'Tüm vakitlerde sessize al',
    'kahfReminder': 'Cuma günü Kehf Suresi hatırlatması',
    'kahfAfter': 'Güneş doğduktan sonra',
    'kahfTitle': 'Kehf Suresi',
    'kahfBody': 'Bugün Cuma: Kehf Suresi\'ni okudunuz mu?',
    'appearance': 'Görünüm',
    'themeMode': 'Tema',
    'themeSystem': 'Sistem',
    'themeLight': 'Açık',
    'themeDark': 'Koyu',
    'accentColor': 'Renk',
    'language': 'Dil',
    'defaultCityName': 'İstanbul',
    'snd_ezan_uyghur': 'Uygurca ezan',
    'snd_ezan_chiraylik': 'Dünyanın en güzel ezanı (Uygurca)',
    'snd_ezan_qelib': 'Kalbe işleyen ezan (Uygurca)',
    'snd_ezan_kabe': 'Muhteşem Kabe ezanı',
    'snd_ezan_abdussamed': 'Abdulbasit Abdussamed (Arapça ve meal)',
    'qiblaLastKnown': 'Son bilinen konuma göre gösteriliyor',
    'monFast': 'Pazartesi orucu',
    'thuFast': 'Perşembe orucu',
    'whiteAndMon': 'Beyaz gün ve Pazartesi orucu',
    'whiteAndThu': 'Beyaz gün ve Perşembe orucu',
    'loadFailed': 'Vakitler alınamadı.',
  },
  'en': {
    'appName': 'Muezzin',
    'friday': 'Friday prayer',
    'navTimes': 'Times',
    'navQibla': 'Qibla',
    'navCalendar': 'Calendar',
    'navTasbih': 'Tasbih',
    'navSettings': 'Settings',
    'whiteDayFast': 'White-day fast',
    'location': 'Location',
    'nextPrayer': 'Next prayer',
    'upcomingFasts': 'Upcoming fasting days',
    'needSetup': 'To start, choose your location in Settings.',
    'locationSection': 'Location',
    'locationHint': 'Choose country, city and district, or detect with GPS.',
    'useGps': 'Use my current location',
    'locationSaved': 'Location saved',
    'currentGpsName': 'Current location',
    'sourceNote': 'Times come from the Diyanet table. With GPS a calculation method is used (may differ by 1-2 min).',
    'noInternet': 'No internet connection or the server is unreachable. Check your connection and try again.',
    'regionLabel': 'City / province',
    'districtLabel': 'District',
    'countryPick': 'Country',
    'listLoading': 'Loading list...',
    'listFailed': 'Could not load the list',
    'pickCountryFirst': 'Choose a country first',
    'pickRegionFirst': 'Choose a city first',
    'useThisPlace': 'Use this place',
    'gpsFailed': 'Could not determine location',
    'todayPrayed': 'Today\'s prayers',
    'todayPrayedHint': 'Mark the prayers you performed',
    'makruhTitle': 'Disliked prayer times (approximate)',
    'makruhSunrise': 'After sunrise',
    'makruhNoon': 'Midday (zenith)',
    'makruhSunset': 'Before sunset',
    'qiblaTitle': 'Qibla direction',
    'qiblaHint': 'Hold the phone flat. When the Kaaba mark reaches the top arrow you face the Qibla.',
    'qiblaAligned': 'Facing the Qibla',
    'locationNeeded': 'Location permission is needed to compute the Qibla.',
    'retry': 'Retry',
    'noCompass': 'This device has no compass sensor. Use the degrees above with a compass.',
    'calibrate': 'To calibrate the compass, move the phone in a figure 8.',
    'north': 'N',
    'tasbihTitle': 'Tasbih',
    'tasbihTarget': 'Target',
    'tasbihFree': 'Unlimited',
    'tasbihReset': 'Reset',
    'tasbihDone': 'Target reached',
    'tasbihTap': 'Tap to count',
    'calendarTitle': 'Calendar',
    'monthTable': 'Monthly prayer times',
    'legendWhite': 'White day',
    'legendMonThu': 'Monday / Thursday',
    'colDate': 'Date',
    'settings': 'Settings',
    'notifications': 'Prayer notifications',
    'notifyThis': 'Notification',
    'leadBefore': 'Remind before the time',
    'onTime': 'On time',
    'silentThis': 'Silence the phone at prayer time',
    'silentDuration': 'Silent duration',
    'sound': 'Notification sound',
    'soundDefault': 'Default sound',
    'soundPickPhone': 'Pick from phone',
    'soundPreview': 'Preview',
    'soundStop': 'Stop',
    'soundApplyAll': 'Apply to all prayers',
    'soundNoBundled': 'No bundled adhan sounds. Put the audio files in android_native/res/raw.',
    'soundAndroidOnly': 'Sound selection is supported on Android only.',
    'soundBundledHeader': 'Adhan sounds',
    'fridaySection': 'Friday prayer',
    'fridayReminder': 'Remind before Friday prayer',
    'fridayLead': 'How long before',
    'fridaySilent': 'Silence during Friday prayer',
    'fridayTitle': 'Friday prayer',
    'fridayNow': 'It is time for Friday prayer',
    'silentSection': 'Silent mode',
    'silentNeedAccess': 'Silent mode needs the "Do Not Disturb" permission.',
    'silentGrant': 'Grant',
    'silentGranted': 'Granted',
    'silentIosNote': 'iPhone does not allow automatic silencing.',
    'statusSection': 'Status bar and widget',
    'statusNotif': 'Show all prayer times in the notification bar',
    'statusNotifHint': 'Pull down the bar to see all six times in one row.',
    'widgetAdd': 'Add widget to home screen',
    'widgetManual': 'Long-press the home screen, choose Widgets, then "Muezzin".',
    'widgetRequested': 'Widget request sent',
    'statusOpenApp': 'Open the app to refresh the times',
    'fridayShort': 'Fri',
    'fastingSection': 'Fasting reminders',
    'whiteDays': 'White-day fast (Hijri 13-14-15)',
    'monThu': 'Monday / Thursday fast',
    'sahurAlert': 'Suhoor alert (before Fajr)',
    'eveningBefore': 'Remind the evening before',
    'ramadanSection': 'Ramadan',
    'ramadanAlerts': 'Ramadan reminders (suhoor and iftar)',
    'iftarLead': 'Remind before iftar',
    'ramadanFast': 'Ramadan fast',
    'notifIftarTitle': 'Iftar time',
    'save': 'Save',
    'saved': 'Saved',
    'chPrayer': 'Prayer times',
    'chFasting': 'Fasting reminders',
    'notifPrayerTitle': 'Prayer time',
    'notifTomorrowFastTitle': 'Fasting day tomorrow',
    'notifSahurTitle': 'Suhoor time',
    'allCardTitle': 'For all prayers',
    'allCardHint': 'Changes here apply to all six prayers. You can still set each prayer separately below.',
    'allNotify': 'Notify at all prayers',
    'allSilent': 'Silence at all prayers',
    'kahfReminder': 'Friday Surat al-Kahf reminder',
    'kahfAfter': 'After sunrise',
    'kahfTitle': 'Surat al-Kahf',
    'kahfBody': 'It is Friday: have you read Surat al-Kahf?',
    'appearance': 'Appearance',
    'themeMode': 'Theme',
    'themeSystem': 'System',
    'themeLight': 'Light',
    'themeDark': 'Dark',
    'accentColor': 'Color',
    'language': 'Language',
    'defaultCityName': 'Istanbul',
    'snd_ezan_uyghur': 'Uyghur adhan',
    'snd_ezan_chiraylik': 'The most beautiful adhan (Uyghur)',
    'snd_ezan_qelib': 'Heart-touching adhan (Uyghur)',
    'snd_ezan_kabe': 'Majestic Kaaba adhan',
    'snd_ezan_abdussamed': 'Abdul Basit Abdus Samad (Arabic with meaning)',
    'qiblaLastKnown': 'Shown for your last known location',
    'monFast': 'Monday fast',
    'thuFast': 'Thursday fast',
    'whiteAndMon': 'White-day and Monday fast',
    'whiteAndThu': 'White-day and Thursday fast',
    'loadFailed': 'Could not fetch prayer times.',
  },
  'ar': {
    'appName': 'مؤذن',
    'friday': 'صلاة الجمعة',
    'navTimes': 'الأوقات',
    'navQibla': 'القبلة',
    'navCalendar': 'التقويم',
    'navTasbih': 'المسبحة',
    'navSettings': 'الإعدادات',
    'whiteDayFast': 'صيام الأيام البيض',
    'location': 'الموقع',
    'nextPrayer': 'الصلاة القادمة',
    'upcomingFasts': 'أيام الصيام القادمة',
    'needSetup': 'لبدء الاستخدام اختر موقعك من «الإعدادات».',
    'locationSection': 'الموقع',
    'locationHint': 'اختر الدولة والمدينة والمنطقة، أو حدّد موقعك بالـ GPS.',
    'useGps': 'استخدم موقعي الحالي',
    'locationSaved': 'تم حفظ الموقع',
    'currentGpsName': 'الموقع الحالي',
    'sourceNote': 'تؤخذ الأوقات من جدول الديانة. عند اختيار GPS تُحسب الأوقات بطريقة حسابية (قد يكون الفرق دقيقة أو دقيقتين).',
    'noInternet': 'لا يوجد اتصال بالإنترنت أو تعذّر الوصول إلى الخادم. تحقق من الاتصال وأعد المحاولة.',
    'regionLabel': 'المدينة / الولاية',
    'districtLabel': 'المنطقة',
    'countryPick': 'الدولة',
    'listLoading': 'جارٍ تحميل القائمة...',
    'listFailed': 'تعذّر تحميل القائمة',
    'pickCountryFirst': 'اختر الدولة أولاً',
    'pickRegionFirst': 'اختر المدينة أولاً',
    'useThisPlace': 'استخدم هذا المكان',
    'gpsFailed': 'تعذّر تحديد الموقع',
    'todayPrayed': 'صلوات اليوم',
    'todayPrayedHint': 'علّم الصلوات التي أديتها',
    'makruhTitle': 'أوقات كراهة الصلاة (تقريبية)',
    'makruhSunrise': 'بعد شروق الشمس',
    'makruhNoon': 'وقت الزوال',
    'makruhSunset': 'قبل غروب الشمس',
    'qiblaTitle': 'اتجاه القبلة',
    'qiblaHint': 'أمسك الهاتف مستوياً. عندما تصل علامة الكعبة إلى السهم العلوي تكون متجهاً نحو القبلة.',
    'qiblaAligned': 'أنت متجه نحو القبلة',
    'locationNeeded': 'يلزم إذن الموقع لحساب القبلة.',
    'retry': 'أعد المحاولة',
    'noCompass': 'لا يوجد حساس بوصلة في هذا الجهاز. استخدم الدرجة أعلاه مع بوصلة.',
    'calibrate': 'لمعايرة البوصلة حرّك الهاتف على شكل «8».',
    'north': 'ش',
    'tasbihTitle': 'المسبحة',
    'tasbihTarget': 'الهدف',
    'tasbihFree': 'بلا حد',
    'tasbihReset': 'إعادة',
    'tasbihDone': 'تم بلوغ الهدف',
    'tasbihTap': 'المس للعد',
    'calendarTitle': 'التقويم',
    'monthTable': 'جدول الأوقات الشهري',
    'legendWhite': 'الأيام البيض',
    'legendMonThu': 'الاثنين / الخميس',
    'colDate': 'التاريخ',
    'settings': 'الإعدادات',
    'notifications': 'إشعارات الصلاة',
    'notifyThis': 'إشعار',
    'leadBefore': 'نبّهني قبل الوقت',
    'onTime': 'في الوقت',
    'silentThis': 'كتم الهاتف وقت الصلاة',
    'silentDuration': 'مدة الكتم',
    'sound': 'صوت الإشعار',
    'soundDefault': 'الصوت الافتراضي',
    'soundPickPhone': 'اختر من الهاتف',
    'soundPreview': 'استماع',
    'soundStop': 'إيقاف',
    'soundApplyAll': 'تطبيق على كل الأوقات',
    'soundNoBundled': 'لا توجد أصوات أذان مدمجة. ضع ملفات الصوت في android_native/res/raw.',
    'soundAndroidOnly': 'اختيار الصوت مدعوم على أندرويد فقط.',
    'soundBundledHeader': 'أصوات الأذان',
    'fridaySection': 'صلاة الجمعة',
    'fridayReminder': 'التذكير قبل صلاة الجمعة',
    'fridayLead': 'قبل كم من الوقت',
    'fridaySilent': 'كتم الهاتف أثناء صلاة الجمعة',
    'fridayTitle': 'صلاة الجمعة',
    'fridayNow': 'حان وقت صلاة الجمعة',
    'silentSection': 'الوضع الصامت',
    'silentNeedAccess': 'يلزم إذن «عدم الإزعاج» (Do Not Disturb) للوضع الصامت.',
    'silentGrant': 'منح الإذن',
    'silentGranted': 'تم منح الإذن',
    'silentIosNote': 'الكتم التلقائي غير مدعوم على آيفون.',
    'statusSection': 'شريط الإشعارات والودجت',
    'statusNotif': 'عرض جميع أوقات الصلاة في شريط الإشعارات',
    'statusNotifHint': 'عند سحب الشريط للأسفل تظهر الأوقات الستة في سطر واحد.',
    'widgetAdd': 'إضافة ودجت إلى الشاشة الرئيسية',
    'widgetManual': 'اضغط مطولاً على الشاشة الرئيسية، ثم اختر «مؤذن» من الودجت.',
    'widgetRequested': 'تم إرسال طلب إضافة الودجت',
    'statusOpenApp': 'افتح التطبيق لتحديث الأوقات',
    'fridayShort': 'الجمعة',
    'fastingSection': 'تذكيرات الصيام',
    'whiteDays': 'صيام الأيام البيض (13-14-15 هجري)',
    'monThu': 'صيام الاثنين / الخميس',
    'sahurAlert': 'تنبيه السحور (قبل الفجر)',
    'eveningBefore': 'ذكّرني مساء اليوم السابق',
    'ramadanSection': 'رمضان',
    'ramadanAlerts': 'تذكير رمضان (السحور والإفطار)',
    'iftarLead': 'نبّهني قبل الإفطار',
    'ramadanFast': 'صيام رمضان',
    'notifIftarTitle': 'وقت الإفطار',
    'save': 'حفظ',
    'saved': 'تم الحفظ',
    'chPrayer': 'أوقات الصلاة',
    'chFasting': 'تذكيرات الصيام',
    'notifPrayerTitle': 'وقت الصلاة',
    'notifTomorrowFastTitle': 'غداً يوم صيام',
    'notifSahurTitle': 'وقت السحور',
    'allCardTitle': 'لكل الأوقات',
    'allCardHint': 'التغيير هنا يُطبَّق على الأوقات الستة كلها. يمكنك ضبط كل وقت على حدة بالأسفل.',
    'allNotify': 'إشعار في كل الأوقات',
    'allSilent': 'كتم الهاتف في كل الأوقات',
    'kahfReminder': 'تذكير بسورة الكهف يوم الجمعة',
    'kahfAfter': 'بعد شروق الشمس',
    'kahfTitle': 'سورة الكهف',
    'kahfBody': 'اليوم الجمعة: هل قرأت سورة الكهف؟',
    'appearance': 'المظهر',
    'themeMode': 'السمة',
    'themeSystem': 'النظام',
    'themeLight': 'فاتح',
    'themeDark': 'داكن',
    'accentColor': 'اللون',
    'language': 'اللغة',
    'defaultCityName': 'إسطنبول',
    'snd_ezan_uyghur': 'أذان بالأويغورية',
    'snd_ezan_chiraylik': 'أجمل أذان في العالم (أويغوري)',
    'snd_ezan_qelib': 'أذان يلامس القلب (أويغوري)',
    'snd_ezan_kabe': 'أذان الكعبة المهيب',
    'snd_ezan_abdussamed': 'عبد الباسط عبد الصمد (عربي مع المعنى)',
    'qiblaLastKnown': 'معروض بحسب آخر موقع معروف',
    'monFast': 'صيام الاثنين',
    'thuFast': 'صيام الخميس',
    'whiteAndMon': 'صيام الأيام البيض والاثنين',
    'whiteAndThu': 'صيام الأيام البيض والخميس',
    'loadFailed': 'تعذّر جلب الأوقات.',
  },
};

const Map<String, Map<String, String>> _lists = {
  'ug': {
    'prayerNames': 'بامدات|قۇياش|پېشىن|ئەسىر|ئاخشام|خۇپتەن',
    'weekdays': 'دۈشەنبە|سەيشەنبە|چارشەنبە|پەيشەنبە|جۈمە|شەنبە|يەكشەنبە',
    'weekdaysShort': 'دۈ|سە|چا|پە|جۈ|شە|يە',
    'gregorianMonths': 'يانۋار|فېۋرال|مارت|ئاپرېل|ماي|ئىيۇن|ئىيۇل|ئاۋغۇست|سېنتەبىر|ئۆكتەبىر|نويابىر|دېكابىر',
    'hijriMonths': 'مۇھەررەم|سەپەر|رەبىئۇلئەۋۋەل|رەبىئۇلئاخىر|جۈمادىئۇلئەۋۋەل|جۈمادىئۇلئاخىر|رەجەب|شەئبان|رامىزان|شەۋۋال|زۇلقەئدە|زۇلھەججە',
  },
  'tr': {
    'prayerNames': 'İmsak|Güneş|Öğle|İkindi|Akşam|Yatsı',
    'weekdays': 'Pazartesi|Salı|Çarşamba|Perşembe|Cuma|Cumartesi|Pazar',
    'weekdaysShort': 'Pzt|Sal|Çar|Per|Cum|Cmt|Paz',
    'gregorianMonths': 'Ocak|Şubat|Mart|Nisan|Mayıs|Haziran|Temmuz|Ağustos|Eylül|Ekim|Kasım|Aralık',
    'hijriMonths': 'Muharrem|Safer|Rebiülevvel|Rebiülahir|Cemaziyelevvel|Cemaziyelahir|Recep|Şaban|Ramazan|Şevval|Zilkade|Zilhicce',
  },
  'en': {
    'prayerNames': 'Fajr|Sunrise|Dhuhr|Asr|Maghrib|Isha',
    'weekdays': 'Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday',
    'weekdaysShort': 'Mon|Tue|Wed|Thu|Fri|Sat|Sun',
    'gregorianMonths': 'January|February|March|April|May|June|July|August|September|October|November|December',
    'hijriMonths': 'Muharram|Safar|Rabi al-awwal|Rabi al-thani|Jumada al-awwal|Jumada al-thani|Rajab|Shaban|Ramadan|Shawwal|Dhu al-Qadah|Dhu al-Hijjah',
  },
  'ar': {
    'prayerNames': 'الفجر|الشروق|الظهر|العصر|المغرب|العشاء',
    'weekdays': 'الاثنين|الثلاثاء|الأربعاء|الخميس|الجمعة|السبت|الأحد',
    'weekdaysShort': 'اثن|ثلا|أرب|خمي|جمع|سبت|أحد',
    'gregorianMonths': 'يناير|فبراير|مارس|أبريل|مايو|يونيو|يوليو|أغسطس|سبتمبر|أكتوبر|نوفمبر|ديسمبر',
    'hijriMonths': 'محرم|صفر|ربيع الأول|ربيع الآخر|جمادى الأولى|جمادى الآخرة|رجب|شعبان|رمضان|شوال|ذو القعدة|ذو الحجة',
  },
};

const Map<String, Map<String, String>> _fall = {
  'ug': {
    'todayFast': 'بۈگۈن: {label}',
    'remaining_h': '{h} سائەت {m} مىنۇت قالدى',
    'remaining_m': '{m} مىنۇت قالدى',
    'qiblaDegrees': 'قىبلە: {d}° (شىمالدىن)',
    'qiblaDistance': 'كەبىگىچە: {km} كىلومېتىر',
    'minutes': '{m} مىنۇت',
    'fridayBefore': 'جۈمە نامىزىغا {m} مىنۇت قالدى',
    'ifBody0': 'ئىپتار ۋاقتى كىردى',
    'ifBodyN': 'ئىپتارغا {lead} مىنۇت قالدى',
    'prBody0': '{name} ۋاقتى كىردى',
    'prBodyN': '{name} ۋاقتىغا {lead} مىنۇت قالدى',
    'tomBody': '{label} — نىيەت قىلىشنى ئۇنتۇماڭ.',
    'sahBody': '{label} — بامداتقا {lead} مىنۇت قالدى.',
  },
  'tr': {
    'todayFast': 'Bugün: {label}',
    'remaining_h': '{h} sa {m} dk kaldı',
    'remaining_m': '{m} dk kaldı',
    'qiblaDegrees': 'Kıble: {d}° (kuzeyden)',
    'qiblaDistance': 'Kabe\'ye uzaklık: {km} km',
    'minutes': '{m} dk',
    'fridayBefore': 'Cuma namazına {m} dk kaldı',
    'ifBody0': 'İftar vakti girdi',
    'ifBodyN': 'İftara {lead} dk kaldı',
    'prBody0': '{name} vakti girdi',
    'prBodyN': '{name} vaktine {lead} dk kaldı',
    'tomBody': '{label} — niyet etmeyi unutmayın.',
    'sahBody': '{label} — imsaka {lead} dk kaldı.',
  },
  'en': {
    'todayFast': 'Today: {label}',
    'remaining_h': '{h} h {m} min left',
    'remaining_m': '{m} min left',
    'qiblaDegrees': 'Qibla: {d}° (from north)',
    'qiblaDistance': 'Distance to Kaaba: {km} km',
    'minutes': '{m} min',
    'fridayBefore': '{m} min until Friday prayer',
    'ifBody0': 'It is time for iftar',
    'ifBodyN': '{lead} min until iftar',
    'prBody0': 'It is time for {name}',
    'prBodyN': '{lead} min until {name}',
    'tomBody': '{label} — remember your intention.',
    'sahBody': '{label} — {lead} min until Fajr.',
  },
  'ar': {
    'todayFast': 'اليوم: {label}',
    'remaining_h': 'باقي {h} س {m} د',
    'remaining_m': 'باقي {m} د',
    'qiblaDegrees': 'القبلة: {d}° (من الشمال)',
    'qiblaDistance': 'المسافة إلى الكعبة: {km} كم',
    'minutes': '{m} د',
    'fridayBefore': 'باقي {m} د على صلاة الجمعة',
    'ifBody0': 'حان وقت الإفطار',
    'ifBodyN': 'باقي {lead} د على الإفطار',
    'prBody0': 'حان وقت {name}',
    'prBodyN': 'باقي {lead} د على {name}',
    'tomBody': '{label} — لا تنسَ النية.',
    'sahBody': '{label} — باقي {lead} د على الفجر.',
  },
};
