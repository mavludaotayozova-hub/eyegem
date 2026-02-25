import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'dart:math' as math;
import 'dart:convert'; // JSON uchun
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Test tarixini saqlash uchun
import 'package:intl/intl.dart'; // Sanani formatlash uchun

// ---- AppLocalizations va _AppLocalizationsDelegate ----
class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  // TO'LIQ LOKALIZATSIYA QIYMATLARI
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'Vision Flow',
      'testHistoryTitle': 'Test History',
      'noHistory': 'No test history yet.',
      'testDate': 'Date',
      'testResult': 'Result',
      'welcomeMessage': 'Hello!',
      'welcomeSubMessage': 'Let\'s check your vision today with EYE.gem.',
      'infoCardMessage': 'These tests do not replace a professional diagnosis by an ophthalmologist.',
      'settings': 'Settings',
      'language': 'Language',
      'theme': 'Appearance',
      'lightMode': 'Light',
      'darkMode': 'Dark',
      'systemMode': 'System Default',
      'uzbek': 'O\'zbekcha',
      'english': 'English',
      'close': 'Close',
      'ok': 'OK',
      'myopiaHypermetropia': 'Distance Vision',
      'myopiaHypermetropiaDesc': 'Sharpness check',
      'colorBlindness': 'Color Perception',
      'colorBlindnessDesc': 'Color differentiation',
      'dryEye': 'Dry Eye Syndrome',
      'dryEyeDesc': 'Comfort assessment',
      'astigmatism': 'Astigmatism',
      'astigmatismDesc': 'Cornea check',
      'amslerGrid': 'Amsler Grid',
      'amslerGridDesc': 'Macula monitoring',
      'navHome': 'Home',
      'navExercises': 'Wellness',
      'navTips': 'Insights',
      'navSettings': 'Settings',
      'testInstructions': 'Test Instructions',
      'startTest': 'Start Test',
      'next': 'Next',
      'finishTest': 'Finish Test',
      'results': 'Results',
      'questionProgress': 'Question {current}/{total}',
      'stepProgress': 'Step {current}/{total}',
      'answerYes': 'YES',
      'answerNo': 'NO',
      'enterSeenNumber': 'Enter the number you see:',
      'dryEyeOptionNever': 'Never',
      'dryEyeOptionSometimes': 'Sometimes',
      'dryEyeOptionOften': 'Often',
      'dryEyeOptionAlways': 'Always',
      'dryEyeResultNormal': 'Your eyes seem to be in a comfortable state.',
      'dryEyeResultMild': 'Mild symptoms of dry eye are present. Pay attention to eye hydration.',
      'dryEyeResultModerate': 'Moderate symptoms of dry eye. Consider consulting an ophthalmologist.',
      'dryEyeResultSevere': 'Severe symptoms of dry eye. It is highly recommended to consult an ophthalmologist.',
      'colorTestResultNormal': 'You perceive colors accurately.',
      'colorTestResultProblem': 'Difficulty in distinguishing some colors was noted. It is advisable to consult a specialist.',
      'visionTestResultGood': 'Your vision appears to be normal ({percentage}%).',
      'visionTestResultConsult': 'Deviations in your vision were detected. Please consult a doctor ({percentage}%).',
      'visionTestGreat': 'Excellent!',
      'visionTestAttention': 'Attention!',
      'astigmatismResultNoClear': 'No clear signs of astigmatism based on this screening.',
      'astigmatismResultPossible': 'Possible astigmatism indicated. Consult an ophthalmologist.',
      'amslerResultNormal': 'Grid appears normal based on this screening.',
      'amslerResultIrregularities': 'Grid irregularities noted. Consult an ophthalmologist IMMEDIATELY.',
      'linesEqualQuery': 'Are all lines equally sharp and dark?',
      'gridNormalQuery': 'Does the grid appear normal (all lines straight, no missing areas)?',
      'exerciseFocusTitle': 'Focus Shift',
      'exerciseFocusDesc': 'Alternate focus between a near object and a distant one for 2 minutes.',
      'exercisePalmingTitle': 'Palming',
      'exercisePalmingDesc': 'Rub palms, gently cover closed eyes for 1-2 minutes to relax.',
      'exercise202020Title': '20-20-20 Rule',
      'exercise202020Desc': 'Every 20 minutes, look 20 feet away for 20 seconds.',
      'tipScreenTimeTitle': 'Manage Screen Time',
      'tipScreenTimeDesc': 'Take regular breaks. Blink often. Adjust screen brightness.',
      'tipDietTitle': 'Healthy Diet',
      'tipDietDesc': 'Eat foods rich in vitamins A, C, E, and Zinc. (e.g., carrots, spinach, fish).',
      'tipUvProtectionTitle': 'UV Protection',
      'tipUvProtectionDesc': 'Wear sunglasses that block 100% of UVA and UVB rays.',
      'tipRegularCheckupsTitle': 'Regular Checkups',
      'tipRegularCheckupsDesc': 'Visit your ophthalmologist regularly for comprehensive eye exams.',
    },
    'uz': {
      'appTitle': 'Ko\'z Nuri',
      'testHistoryTitle': 'Testlar Tarixi',
      'noHistory': 'Hozircha test tarixi yo\'q.',
      'testDate': 'Sana',
      'testResult': 'Natija',
      'welcomeMessage': 'Salom!',
      'welcomeSubMessage': 'Keling, bugun ko\'rish qobiliyatingizni tekshiramiz EYE.gem bilan.',
      'infoCardMessage': 'Ushbu testlar oftalmolog tomonidan oʻtkaziladigan professional diagnostika oʻrnini bosmaydi.',
      'settings': 'Sozlamalar',
      'language': 'Til',
      'theme': 'Koʻrinish',
      'lightMode': 'Yorug\'',
      'darkMode': 'Qorong\'u',
      'systemMode': 'Tizim Sozlamasi',
      'uzbek': 'O\'zbekcha',
      'english': 'Inglizcha',
      'close': 'Yopish',
      'ok': 'OK',
      'myopiaHypermetropia': 'Uzoqni Ko\'rish',
      'myopiaHypermetropiaDesc': 'Keskinlik tekshiruvi',
      'colorBlindness': 'Rang Ajratish',
      'colorBlindnessDesc': 'Rang farqlash',
      'dryEye': 'Quruq Koʻz Sindromi',
      'dryEyeDesc': 'Qulaylikni baholash',
      'astigmatism': 'Astigmatizm',
      'astigmatismDesc': 'Shox parda tekshiruvi',
      'amslerGrid': 'Amsler To\'ri',
      'amslerGridDesc': 'Makula kuzatuvi',
      'navHome': 'Asosiy',
      'navExercises': 'Mashqlar',
      'navTips': 'Maslahatlar',
      'navSettings': 'Sozlamalar',
      'testInstructions': 'Test Yo\'riqnomasi',
      'startTest': 'Testni Boshlash',
      'next': 'Keyingisi',
      'finishTest': 'Testni Tugatish',
      'results': 'Natijalar',
      'questionProgress': 'Savol {current}/{total}',
      'stepProgress': 'Qadam {current}/{total}',
      'answerYes': 'HA',
      'answerNo': 'YO\'Q',
      'enterSeenNumber': 'Koʻrgan raqamingizni kiriting:',
      'dryEyeOptionNever': 'Hech qachon',
      'dryEyeOptionSometimes': 'Baʼzan',
      'dryEyeOptionOften': 'Tez-tez',
      'dryEyeOptionAlways': 'Doimo',
      'dryEyeResultNormal': 'Koʻzlaringiz qulay holatda koʻrinadi.',
      'dryEyeResultMild': 'Quruq koʻzning yengil alomatlari mavjud. Koʻz namligiga eʼtibor bering.',
      'dryEyeResultModerate': 'Oʻrtacha darajadagi quruq koʻz alomatlari. Oftalmologga murojaat qilishni oʻylab koʻring.',
      'dryEyeResultSevere': 'Quruq koʻzning jiddiy alomatlari. Oftalmologga murojaat qilishingiz qatʼiy tavsiya etiladi.',
      'colorTestResultNormal': 'Ranglarni aniq ajratasiz.',
      'colorTestResultProblem': 'Ba\'zi ranglarni ajratishda qiyinchilik kuzatildi. Mutaxassisga murojaat qilish tavsiya etiladi.',
      'visionTestResultGood': 'Koʻrishingiz normal darajada ({percentage}%).',
      'visionTestResultConsult': 'Koʻrishingizda ogʻishlar aniqlandi. Shifokor ko`rigiga uchrashing ({percentage}%).',
      'visionTestGreat': 'Ajoyib!',
      'visionTestAttention': 'Diqqat!',
      'astigmatismResultNoClear': 'Ushbu skrining asosida astigmatizmning aniq belgilari yo\'q.',
      'astigmatismResultPossible': 'Astigmatizm bo\'lishi mumkinligi ko\'rsatildi. Oftalmologga murojaat qiling.',
      'amslerResultNormal': 'Ushbu skrining asosida to\'r normal ko\'rinadi.',
      'amslerResultIrregularities': 'To\'rda tartibsizliklar qayd etildi. DARHOL oftalmologga murojaat qiling.',
      'linesEqualQuery': 'Barcha chiziqlar bir xil aniqlikda va qoralikdami?',
      'gridNormalQuery': 'To\'r normal ko\'rinadimi (barcha chiziqlar to\'g\'ri, yo\'qolgan joylar yo\'qmi)?',
      'exerciseFocusTitle': 'Fokusni O\'zgartirish',
      'exerciseFocusDesc': 'Yaqin va uzoq obyektlarga navbatma-navbat 2 daqiqa qarang.',
      'exercisePalmingTitle': 'Palming',
      'exercisePalmingDesc': 'Kaftlarni isitib, yopiq ko\'zlarni 1-2 daqiqa yengil yoping, dam oling.',
      'exercise202020Title': '20-20-20 Qoidasi',
      'exercise202020Desc': 'Har 20 daqiqada 20 fut uzoqlikka 20 soniya qarang.',
      'tipScreenTimeTitle': 'Ekran Vaqtini Boshqarish',
      'tipScreenTimeDesc': 'Muntazam tanaffuslar qiling. Ko\'p marta ko\'z qising. Ekran yorqinligini sozlang.',
      'tipDietTitle': 'Sog\'lom Ovqatlanish',
      'tipDietDesc': 'A, C, E vitaminlari va Ruxga boy ovqatlarni iste\'mol qiling (masalan, sabzi, ismaloq, baliq).',
      'tipUvProtectionTitle': 'UV Nurlaridan Himoya',
      'tipUvProtectionDesc': '100% UVA va UVB nurlarini to\'suvchi quyoshdan saqlaydigan ko\'zoynak taqing.',
      'tipRegularCheckupsTitle': 'Muntazam Tekshiruvlar',
      'tipRegularCheckupsDesc': 'Ko\'zni to\'liq tekshirish uchun muntazam ravishda oftalmologga boring.',
    },
  };
  String translate(String key) => _localizedValues[locale.languageCode]?[key] ?? key;
  String translateWithParams(String key, Map<String, String> params) {
    String? translation = _localizedValues[locale.languageCode]?[key];
    if (translation == null) return key;
    params.forEach((paramKey, value) => translation = translation!.replaceAll('{$paramKey}', value));
    return translation!;
  }
}
class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();
  @override bool isSupported(Locale locale) => ['en', 'uz'].contains(locale.languageCode);
  @override Future<AppLocalizations> load(Locale locale) => Future.value(AppLocalizations(locale));
  @override bool shouldReload(_AppLocalizationsDelegate old) => false;
}

// ---- AppState ----
class AppState with ChangeNotifier {
  Locale _locale = const Locale('uz');
  ThemeMode _themeMode = ThemeMode.light;
  List<TestResultData> _testHistory = [];

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  List<TestResultData> get testHistory => _testHistory;

  AppState() {
    _loadTestHistory();
  }

  void setLocale(Locale newLocale) { if (_locale == newLocale) return; _locale = newLocale; notifyListeners(); }
  void setThemeMode(ThemeMode newThemeMode) { if (_themeMode == newThemeMode) return; _themeMode = newThemeMode; notifyListeners(); }

  Future<void> addTestResult(TestResultData result) async {
    _testHistory.insert(0, result);
    if (_testHistory.length > 10) {
      _testHistory = _testHistory.sublist(0, 10);
    }
    await _saveTestHistory();
    notifyListeners();
  }

  Future<void> _loadTestHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? historyString = prefs.getString('testHistory');
      if (historyString != null && historyString.isNotEmpty) {
        final List<dynamic> decodedHistory = jsonDecode(historyString);
        _testHistory = decodedHistory.map((item) => TestResultData.fromJson(item as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      _testHistory = [];
      await _saveTestHistory();
    }
    notifyListeners();
  }

  Future<void> _saveTestHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedHistory = jsonEncode(_testHistory.map((item) => item.toJson()).toList());
    await prefs.setString('testHistory', encodedHistory);
  }
}

// ---- Test Natijasi Modeli ----
class TestResultData {
  final String testNameKey;
  final String resultSummaryKey;
  final Map<String, String>? resultParams;
  final DateTime date;
  final bool isGoodResult;

  TestResultData({
    required this.testNameKey,
    required this.resultSummaryKey,
    this.resultParams,
    required this.date,
    required this.isGoodResult,
  });

  Map<String, dynamic> toJson() => {
    'testNameKey': testNameKey,
    'resultSummaryKey': resultSummaryKey,
    'resultParams': resultParams,
    'date': date.toIso8601String(),
    'isGoodResult': isGoodResult,
  };

  factory TestResultData.fromJson(Map<String, dynamic> json) => TestResultData(
    testNameKey: json['testNameKey'] as String,
    resultSummaryKey: json['resultSummaryKey'] as String,
    resultParams: json['resultParams'] != null ? Map<String, String>.from(json['resultParams'] as Map) : null,
    date: DateTime.parse(json['date'] as String),
    isGoodResult: json['isGoodResult'] as bool,
  );
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(ChangeNotifierProvider(create: (context) => AppState(), child: const VisionApp()));
}

class VisionApp extends StatelessWidget {
  const VisionApp({super.key});
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return MaterialApp(
      title: 'Vision Flow',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: appState.themeMode,
      locale: appState.locale,
      supportedLocales: const [Locale('en', ''), Locale('uz', '')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const MainScreen(),
    );
  }
}

// ---- TEMALAR ----
class AppThemes {
  static final Color _primaryLight = const Color(0xFF7B61FF);
  static final Color _secondaryLight = const Color(0xFF61DFFF);
  static final Color _backgroundLight = const Color(0xFFF4F7FF);
  static final Color _surfaceLight = Colors.white;
  static final Color _onSurfaceLight = const Color(0xFF3C3A5C);

  static final Color _primaryDark = const Color(0xFF937EFF);
  static final Color _secondaryDark = const Color(0xFF70E8FF);
  static final Color _backgroundDark = const Color(0xFF1A202C);
  static final Color _surfaceDark = const Color(0xFF2E3047);
  static final Color _onSurfaceDark = const Color(0xFFE4E4FB);

  static const String _fontFamily = 'Poppins';

  static ThemeData _buildTheme(Brightness brightness) {
    bool isDark = brightness == Brightness.dark;
    Color primary = isDark ? _primaryDark : _primaryLight;
    Color secondary = isDark ? _secondaryDark : _secondaryLight;
    Color background = isDark ? _backgroundDark : _backgroundLight;
    Color surface = isDark ? _surfaceDark : _surfaceLight;
    Color onPrimary = Colors.white;
    Color onSecondary = isDark ? Colors.black : Colors.black;
    Color onSurfaceColor = isDark ? _onSurfaceDark : _onSurfaceLight;
    Color onBackgroundColor = isDark ? _onSurfaceDark : _onSurfaceLight;
    Color errorColor = isDark ? Colors.red.shade300 : Colors.red.shade600;
    Color shadow = isDark ? Colors.black.withOpacity(0.4) : _primaryLight.withOpacity(0.1);

    return ThemeData(
      colorScheme: ColorScheme( brightness: brightness, primary: primary, onPrimary: onPrimary, secondary: secondary, onSecondary: onSecondary, error: errorColor, onError: isDark ? Colors.black : Colors.white, background: background, onBackground: onBackgroundColor, surface: surface, onSurface: onSurfaceColor, shadow: shadow, tertiary: secondary),
      fontFamily: _fontFamily, useMaterial3: true, scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme( backgroundColor: background, elevation: 0, centerTitle: false, iconTheme: IconThemeData(color: primary, size: 26), titleTextStyle: TextStyle(fontFamily: _fontFamily, fontSize: 24, fontWeight: FontWeight.bold, color: onSurfaceColor), systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark)),
      textTheme: TextTheme(
        headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: onSurfaceColor, letterSpacing: -0.5),
        headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: onSurfaceColor),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: onPrimary), // Karta sarlavhasi (gradient ustida)
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: onSurfaceColor),
        bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: onSurfaceColor.withOpacity(0.75), height: 1.5),
        bodyMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.normal, color: onSurfaceColor.withOpacity(0.65), height: 1.4),
        labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: onPrimary, letterSpacing: 0.5),
      ),
      cardTheme: CardTheme( elevation: isDark ? 1 : 3, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), color: surface, margin: const EdgeInsets.symmetric(vertical: 8.0), shadowColor: shadow.withOpacity(0.5) ),
      floatingActionButtonTheme: FloatingActionButtonThemeData( backgroundColor: primary, foregroundColor: onPrimary, elevation: 4, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData( backgroundColor: surface, selectedItemColor: primary, unselectedItemColor: onSurfaceColor.withOpacity(0.5), selectedLabelStyle: TextStyle(fontFamily: _fontFamily, fontWeight: FontWeight.w600, fontSize: 11.5), unselectedLabelStyle: TextStyle(fontFamily: _fontFamily, fontSize: 11), type: BottomNavigationBarType.fixed, elevation: 10, landscapeLayout: BottomNavigationBarLandscapeLayout.centered, showUnselectedLabels: true, selectedIconTheme: IconThemeData(size: 26,), unselectedIconTheme: IconThemeData(size: 24) ),
      dialogTheme: DialogTheme( backgroundColor: surface, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)), elevation: 8, titleTextStyle: TextStyle(fontFamily: _fontFamily, color: primary, fontSize: 20, fontWeight: FontWeight.bold), contentTextStyle: TextStyle(fontFamily: _fontFamily, color: onSurfaceColor.withOpacity(0.8), fontSize: 16, height: 1.45), ),
      elevatedButtonTheme: ElevatedButtonThemeData( style: ElevatedButton.styleFrom( backgroundColor: primary, foregroundColor: onPrimary, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16), textStyle: TextStyle(fontFamily: _fontFamily, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.3), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)), elevation: 2, shadowColor: primary.withOpacity(0.3) ) ),
      textButtonTheme: TextButtonThemeData( style: TextButton.styleFrom( foregroundColor: primary, textStyle: TextStyle(fontFamily: _fontFamily, fontSize: 15, fontWeight: FontWeight.w600) ) ),
      inputDecorationTheme: InputDecorationTheme( filled: true, fillColor: isDark ? surface.withOpacity(0.7) : background.withOpacity(0.5), contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: onSurfaceColor.withOpacity(0.15))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: primary, width: 1.5)), labelStyle: TextStyle(color: primary, fontWeight: FontWeight.w500), hintStyle: TextStyle(color: onSurfaceColor.withOpacity(0.45)), prefixIconColor: primary.withOpacity(0.7), suffixIconColor: primary.withOpacity(0.7) ),
      pageTransitionsTheme: const PageTransitionsTheme( builders: { TargetPlatform.android: ZoomPageTransitionsBuilder(), TargetPlatform.iOS: CupertinoPageTransitionsBuilder(), }, ),
    );
  }
  static final ThemeData lightTheme = _buildTheme(Brightness.light);
  static final ThemeData darkTheme = _buildTheme(Brightness.dark);
}

// ---- ASOSIY EKRAN (BOTTOM NAVIGATION BILAN) ----
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late PageController _pageController;
  late List<AnimationController> _navIconAnimControllers;
  late List<Animation<double>> _navIconScales;
  final List<Widget> _pages = [ const MainMenuPage(), const ExercisesPage(), const TipsPage(), const SettingsPage(), ];
  final List<IconData> _navIcons = [ Icons.home_outlined, Icons.fitness_center_outlined, Icons.lightbulb_outline_rounded, Icons.settings_outlined, ];
  final List<IconData> _navSelectedIcons = [ Icons.home_rounded, Icons.fitness_center_rounded, Icons.lightbulb_rounded, Icons.settings_rounded, ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
    _navIconAnimControllers = List.generate(_pages.length, (index) => AnimationController(vsync: this, duration: const Duration(milliseconds: 180)));
    _navIconScales = _navIconAnimControllers.map((controller) => Tween<double>(begin: 1.0, end: 1.15).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut))).toList();
    if (mounted) {
      _navIconAnimControllers[_selectedIndex].forward();
    }
  }
  @override
  void dispose() {
    _pageController.dispose();
    for (var controller in _navIconAnimControllers) { controller.dispose(); }
    super.dispose();
  }
  void _onItemTapped(int index) {
    if (_selectedIndex == index || !mounted) return;
    _navIconAnimControllers[_selectedIndex].reverse();
    _pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final List<String> _navLabels = [ localizations.translate('navHome'), localizations.translate('navExercises'), localizations.translate('navTips'), localizations.translate('navSettings'), ];

    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          if (!mounted) return;
          _navIconAnimControllers[_selectedIndex].reverse();
          setState(() { _selectedIndex = index; });
          _navIconAnimControllers[_selectedIndex].forward();
        },
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: List.generate(_pages.length, (index) {
          bool isSelected = _selectedIndex == index;
          return BottomNavigationBarItem(
            icon: ScaleTransition(scale: _navIconScales[index], child: Icon(isSelected ? _navSelectedIcons[index] : _navIcons[index])),
            label: _navLabels[index],
          );
        }),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

// ---- BOSH MENYU SAHIFASI (TESTLAR RO'YXATI) ----
class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});
  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}
class _MainMenuPageState extends State<MainMenuPage> with TickerProviderStateMixin{
  late AnimationController _staggeredController;
  final List<Animation<double>> _cardAnimations = [];

  @override
  void initState() {
    super.initState();
    _staggeredController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  }
  @override
  void dispose() { _staggeredController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final appState = Provider.of<AppState>(context);

    final List<TestCategory> testCategories = [
      TestCategory(titleKey: 'myopiaHypermetropia', descKey: 'myopiaHypermetropiaDesc', icon: Icons.visibility_outlined, gradient: [const Color(0xFF8A70FF), const Color(0xFF7B61FF)], screen: const VisionTestScreen()),
      TestCategory(titleKey: 'colorBlindness', descKey: 'colorBlindnessDesc', icon: Icons.palette_outlined, gradient: [const Color(0xFF61DFFF), const Color(0xFF3AC6FF)], screen: const ColorTestScreen()),
      TestCategory(titleKey: 'dryEye', descKey: 'dryEyeDesc', icon: Icons.opacity_outlined, gradient: [const Color(0xFFFFB36B), const Color(0xFFFFA000)], screen: const DryEyeTestScreen()),
      TestCategory(titleKey: 'astigmatism', descKey: 'astigmatismDesc', icon: Icons.filter_tilt_shift_outlined, gradient: [const Color(0xFF43C6AC), const Color(0xFF19A898)], screen: const AstigmatismTestScreen()),
      TestCategory(titleKey: 'amslerGrid', descKey: 'amslerGridDesc', icon: Icons.grid_on_outlined, gradient: [const Color(0xFFF8719D), const Color(0xFFEE5A8C)], screen: const AmslerGridTestScreen()),
    ];

    if (_cardAnimations.isEmpty && testCategories.isNotEmpty) {
      final double interval = 0.5 / testCategories.length;
      for (int i = 0; i < testCategories.length; i++) {
        _cardAnimations.add(
          Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: _staggeredController, curve: Interval(i * interval, (i * interval) + 0.5, curve: Curves.easeOutCubic)),
          ),
        );
      }
      WidgetsBinding.instance.addPostFrameCallback((_) { if(mounted) _staggeredController.forward(); });
    }

    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          backgroundColor: theme.scaffoldBackgroundColor, expandedHeight: 150.0, floating: false, pinned: true, elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: false, titlePadding: const EdgeInsets.only(left: 20, bottom: 16, right: 70),
            title: Text(localizations.translate('welcomeMessage'), style: theme.textTheme.headlineMedium?.copyWith(color: theme.colorScheme.onBackground, fontSize: 20)),
            background: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [theme.colorScheme.primary.withOpacity(0.08), theme.scaffoldBackgroundColor], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
          ),
          actions: [ IconButton(icon: Icon(Icons.history_rounded, color: theme.colorScheme.primary, size: 28), tooltip: localizations.translate('history'), onPressed: () => _showTestHistoryDialog(context, appState.testHistory)) ],
        ),
        SliverToBoxAdapter(
          child: Padding( padding: const EdgeInsets.fromLTRB(20.0, 0, 20.0, 16.0),
            child: Text(localizations.translate('welcomeSubMessage'), style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onBackground.withOpacity(0.65), fontSize: 14.5)),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14.0, crossAxisSpacing: 14.0, childAspectRatio: 0.88),
            delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                if (index >= _cardAnimations.length) return const SizedBox.shrink();
                return FadeTransition(
                  opacity: _cardAnimations[index],
                  child: SlideTransition(
                    position: Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(_cardAnimations[index]),
                    child: _GridItemCard(
                        title: localizations.translate(testCategories[index].titleKey),
                        description: localizations.translate(testCategories[index].descKey),
                        icon: testCategories[index].icon,
                        gradientColors: testCategories[index].gradient,
                        onTap: () { HapticFeedback.mediumImpact(); Navigator.push(context, _createAnimatedRoute(testCategories[index].screen)); }
                    ),
                  ),
                );
              },
              childCount: testCategories.length,
            ),
          ),
        ),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16.0).copyWith(top:24), child: _buildInfoCard(context))),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
      ),
    );
  }
  Widget _buildInfoCard(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(color: theme.colorScheme.surface.withOpacity(0.8), borderRadius: BorderRadius.circular(16), border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
          boxShadow: [BoxShadow(color: theme.colorScheme.shadow, blurRadius: 8, offset: const Offset(0, 3))]),
      child: Row(children: [
        Icon(Icons.info_outline_rounded, color: theme.colorScheme.primary, size: 28), const SizedBox(width: 14),
        Expanded(child: Text(localizations.translate('infoCardMessage'), style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13))),
      ],),);
  }
  void _showTestHistoryDialog(BuildContext context, List<TestResultData> history) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final DateFormat dateFormat = DateFormat('dd MMM yyyy, HH:mm', localizations.locale.languageCode);

    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6, minChildSize: 0.3, maxChildSize: 0.85,
        builder: (_, controller) => Container(
          decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), boxShadow: [BoxShadow(color: theme.colorScheme.shadow, blurRadius: 20, spreadRadius: 2)]),
          child: Column(
            children: [
              Padding(padding: const EdgeInsets.symmetric(vertical: 12.0), child: Container(width: 40, height: 5, decoration: BoxDecoration(color: theme.dividerColor.withOpacity(0.5), borderRadius: BorderRadius.circular(10)))),
              Padding(padding: const EdgeInsets.only(bottom: 12.0), child: Text(localizations.translate('testHistoryTitle'), style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20))),
              Expanded(
                child: history.isEmpty
                    ? Center(child: Padding(padding: const EdgeInsets.all(20.0), child: Text(localizations.translate('noHistory'), style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6)))))
                    : ListView.separated(
                  controller: controller, itemCount: history.length, padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final result = history[index];
                    return ListTile(
                      leading: Icon(result.isGoodResult ? Icons.check_circle_outline_rounded : Icons.error_outline_rounded, color: result.isGoodResult ? theme.colorScheme.secondary : theme.colorScheme.error, size: 30),
                      title: Text(localizations.translate(result.testNameKey), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(localizations.translateWithParams(result.resultSummaryKey, result.resultParams ?? {}), style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 3),
                        Text(dateFormat.format(result.date), style: theme.textTheme.bodySmall?.copyWith(fontSize: 11.5, color: theme.colorScheme.onSurface.withOpacity(0.5))),
                      ],),
                      dense: false,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                    );
                  }, separatorBuilder: (BuildContext context, int index) => const Divider(height: 1, indent: 16, endIndent: 16, thickness: 0.5),
                ),
              ),
              Padding(padding: const EdgeInsets.all(16.0), child: TextButton(onPressed: () => Navigator.pop(context), child: Text(localizations.translate('close').toUpperCase(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- _GridItemCard ----
class _GridItemCard extends StatelessWidget {
  final String title; final String description; final IconData icon; final List<Color> gradientColors; final VoidCallback onTap;
  const _GridItemCard({ required this.title, required this.description, required this.icon, required this.gradientColors, required this.onTap });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 5.0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.0)),
      child: InkWell(
        borderRadius: BorderRadius.circular(22.0), onTap: onTap, splashColor: Colors.white.withOpacity(0.2), highlightColor: Colors.white.withOpacity(0.1),
        child: Container(
          decoration: BoxDecoration( borderRadius: BorderRadius.circular(22.0), gradient: LinearGradient( colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight, stops: const [0.0, 0.8] ),
              boxShadow: [BoxShadow(color: gradientColors.last.withOpacity(0.35), blurRadius: 12, spreadRadius: -2, offset: const Offset(0, 6))]
          ),
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container( padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), shape: BoxShape.circle), child: Icon(icon, size: 30, color: Colors.white)),
              Column( crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white), maxLines: 2, overflow: TextOverflow.ellipsis,),
                  const SizedBox(height: 4),
                  Text(description, style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5, color: Colors.white.withOpacity(0.85)), maxLines: 2, overflow: TextOverflow.ellipsis,),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- Sahifaga o'tish uchun maxsus Route ----
Route _createAnimatedRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var begin = const Offset(0.0, 0.3); var end = Offset.zero; var curve = Curves.easeOutQuint;
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      var fadeTween = Tween<double>(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeIn));
      return SlideTransition(position: animation.drive(tween), child: FadeTransition(opacity: animation.drive(fadeTween), child: child));
    },
    transitionDuration: const Duration(milliseconds: 450),
  );
}

// ---- TEST KATEGORIYASI MODELI ----
class TestCategory {
  final String titleKey; final String descKey; final IconData icon; final List<Color> gradient; final Widget screen;
  TestCategory({ required this.titleKey, required this.descKey, required this.icon, required this.gradient, required this.screen });
}

// ---- MASHQLAR SAHIFASI ----
class ExercisesPage extends StatelessWidget {
  const ExercisesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    final exercises = [ {'icon': Icons.sync_alt_rounded, 'color': theme.colorScheme.primary, 'titleKey': 'exerciseFocusTitle', 'descKey': 'exerciseFocusDesc'}, {'icon': Icons.front_hand_rounded, 'color': theme.colorScheme.secondary, 'titleKey': 'exercisePalmingTitle', 'descKey': 'exercisePalmingDesc'}, {'icon': Icons.timer_10_select_rounded, 'color': theme.colorScheme.tertiary, 'titleKey': 'exercise202020Title', 'descKey': 'exercise202020Desc'}, ];
    return Scaffold(appBar: AppBar(title: Text(localizations.translate('navExercises'))),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0), itemCount: exercises.length,
        itemBuilder: (context, index) {
          final item = exercises[index];
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              leading: CircleAvatar(backgroundColor: (item['color'] as Color).withOpacity(0.15), child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 28), radius: 30),
              title: Text(localizations.translate(item['titleKey'] as String), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
              subtitle: Padding(padding: const EdgeInsets.only(top: 5.0), child: Text(localizations.translate(item['descKey'] as String), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7)))),
            ),);
        },),);
  }
}

// ---- MASLAHATLAR SAHIFASI ----
class TipsPage extends StatelessWidget {
  const TipsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    final tips = [ {'icon': Icons.desktop_windows_rounded, 'color': theme.colorScheme.primary, 'titleKey': 'tipScreenTimeTitle', 'descKey': 'tipScreenTimeDesc'}, {'icon': Icons.restaurant_rounded, 'color': theme.colorScheme.secondary, 'titleKey': 'tipDietTitle', 'descKey': 'tipDietDesc'}, {'icon': Icons.wb_sunny_rounded, 'color': theme.colorScheme.tertiary, 'titleKey': 'tipUvProtectionTitle', 'descKey': 'tipUvProtectionDesc'}, {'icon': Icons.medical_services_rounded, 'color': Colors.blueGrey.shade500, 'titleKey': 'tipRegularCheckupsTitle', 'descKey': 'tipRegularCheckupsDesc'}, ];
    return Scaffold(appBar: AppBar(title: Text(localizations.translate('navTips'))),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0), itemCount: tips.length,
        itemBuilder: (context, index) {
          final item = tips[index];
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              leading: CircleAvatar(backgroundColor: (item['color'] as Color).withOpacity(0.15), child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 28), radius: 30),
              title: Text(localizations.translate(item['titleKey'] as String), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
              subtitle: Padding(padding: const EdgeInsets.only(top: 5.0), child: Text(localizations.translate(item['descKey'] as String), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7)))),
            ),);
        },),);
  }
}

// ---- SOZLAMALAR SAHIFASI ----
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context); final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Scaffold(appBar: AppBar(title: Text(localizations.translate('navSettings'))),
      body: ListView(padding: const EdgeInsets.all(16.0), children: [
        _buildSectionTitle(context, localizations.translate('language')),
        Card(child: Column(children: [ RadioListTile<Locale>(title: Text(localizations.translate('uzbek'), style: theme.textTheme.bodyLarge), value: const Locale('uz'), groupValue: appState.locale, onChanged: (Locale? value) { if (value != null) appState.setLocale(value); }, activeColor: theme.colorScheme.secondary), RadioListTile<Locale>(title: Text(localizations.translate('english'), style: theme.textTheme.bodyLarge), value: const Locale('en'), groupValue: appState.locale, onChanged: (Locale? value) { if (value != null) appState.setLocale(value); }, activeColor: theme.colorScheme.secondary), ],),),
        const SizedBox(height: 24),
        _buildSectionTitle(context, localizations.translate('theme')),
        Card(child: Column(children: [ RadioListTile<ThemeMode>(title: Text(localizations.translate('lightMode'), style: theme.textTheme.bodyLarge), value: ThemeMode.light, groupValue: appState.themeMode, onChanged: (ThemeMode? value) { if (value != null) appState.setThemeMode(value); }, activeColor: theme.colorScheme.secondary), RadioListTile<ThemeMode>(title: Text(localizations.translate('darkMode'), style: theme.textTheme.bodyLarge), value: ThemeMode.dark, groupValue: appState.themeMode, onChanged: (ThemeMode? value) { if (value != null) appState.setThemeMode(value); }, activeColor: theme.colorScheme.secondary), RadioListTile<ThemeMode>(title: Text(localizations.translate('systemMode'), style: theme.textTheme.bodyLarge), value: ThemeMode.system, groupValue: appState.themeMode, onChanged: (ThemeMode? value) { if (value != null) appState.setThemeMode(value); }, activeColor: theme.colorScheme.secondary), ],),),
      ],),);
  }
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(padding: const EdgeInsets.only(left: 4.0, bottom: 10.0, top: 16.0),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),);
  }
}

// ---- TEST SAHIFALARI ----
// VisionTestScreen
class VisionTestScreen extends StatefulWidget {
  const VisionTestScreen({super.key});
  @override
  State<VisionTestScreen> createState() => _VisionTestScreenState();
}
class _VisionTestScreenState extends State<VisionTestScreen> {
  int _currentStep = 0; final PageController _pageController = PageController();
  final List<String> _snellenChart = ['E', 'F P', 'T O Z', 'L P E D', 'E D F C Z', 'D E F P O T E C','D E F P O T E C X N M'];
  final List<bool> _results = [];
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.translate('myopiaHypermetropia'))),
      body: Column(children: [
        LinearProgressIndicator(value: (_currentStep + 1) / _snellenChart.length, minHeight: 8, backgroundColor: theme.colorScheme.surface, color: theme.colorScheme.secondary),
        Expanded(child: PageView.builder(controller: _pageController, physics: const NeverScrollableScrollPhysics(), itemCount: _snellenChart.length, itemBuilder: (context, index) => _buildTestStep(index, localizations, theme))),
      ],),);
  }
  Widget _buildTestStep(int index, AppLocalizations localizations, ThemeData theme) {
    return Padding(padding: const EdgeInsets.all(25), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(localizations.translateWithParams('stepProgress', {'current': '${index + 1}', 'total': '${_snellenChart.length}'}), style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7))), const SizedBox(height: 30),
      Container(padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 25), decoration: BoxDecoration(color: theme.cardTheme.color ?? Colors.white, borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: theme.colorScheme.shadow, blurRadius: 15, offset: const Offset(0, 5))]),
          child: Text(_snellenChart[index], style: TextStyle(fontSize: 55 - (index * 6.5), fontWeight: FontWeight.bold, color: theme.colorScheme.primary, letterSpacing: 2.5))), const SizedBox(height: 50),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        _buildAnswerButton(true, localizations, theme), const SizedBox(width: 20), _buildAnswerButton(false, localizations, theme),
      ],),
    ],),);
  }
  Widget _buildAnswerButton(bool answer, AppLocalizations localizations, ThemeData theme) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), backgroundColor: answer ? theme.colorScheme.secondary : theme.colorScheme.error, foregroundColor: answer ? theme.colorScheme.onSecondary : theme.colorScheme.onError),
      onPressed: () => _handleAnswer(answer),
      icon: Icon(answer ? Icons.check_circle_outline_rounded : Icons.highlight_off_rounded, size: 22),
      label: Text(answer ? localizations.translate('answerYes') : localizations.translate('answerNo'), style: theme.textTheme.labelLarge?.copyWith(fontSize: 15, color: answer ? theme.colorScheme.onSecondary : theme.colorScheme.onError)),
    );
  }
  void _handleAnswer(bool answer) {
    if (!mounted) return;
    _results.add(answer);
    if (_currentStep < _snellenChart.length - 1) { setState(() => _currentStep++); _pageController.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOutCubic);
    } else { _showResult(); }
  }
  void _showResult() {
    if (!mounted) return;
    final localizations = AppLocalizations.of(context)!; final correctAnswers = _results.where((e) => e).length; final isGood = correctAnswers > _snellenChart.length * 0.6; final percentage = (correctAnswers / _snellenChart.length) * 100;
    final resultData = TestResultData(testNameKey: 'myopiaHypermetropia', resultSummaryKey: isGood ? 'visionTestResultGood' : 'visionTestResultConsult', resultParams: {'percentage': percentage.toStringAsFixed(0)}, date: DateTime.now(), isGoodResult: isGood);
    Provider.of<AppState>(context, listen: false).addTestResult(resultData);
    showDialog(context: context, builder: (context) => ResultDialog(
      icon: isGood ? Icons.sentiment_very_satisfied_rounded : Icons.sentiment_very_dissatisfied_rounded, iconColor: isGood ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.error,
      title: localizations.translate(isGood ? 'visionTestGreat' : 'visionTestAttention'),
      message: localizations.translateWithParams(isGood ? 'visionTestResultGood' : 'visionTestResultConsult', {'percentage': percentage.toStringAsFixed(0)}),
    ),);
  }
}

// ColorTestScreen
class ColorTestScreen extends StatefulWidget {
  const ColorTestScreen({super.key});
  @override
  State<ColorTestScreen> createState() => _ColorTestScreenState();
}
class _ColorTestScreenState extends State<ColorTestScreen> {
  int _currentIndex = 0; int _score = 0; final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _ishiharaPlates = [
    {'image': 'assets/images/Ishihara2.png', 'answer': '2'}, {'image': 'assets/images/Ishihara96.png', 'answer': '96'},
    {'image': 'assets/images/Ishihara16.png', 'answer': '16'}, {'image': 'assets/images/Ishihara_00.png', 'answer': '12'},
    {'image': 'assets/images/Ishihara42.png', 'answer': '42'}, {'image': 'assets/images/Ishihara_07.png', 'answer': '45'},


  ];
  @override
  void initState() { super.initState(); _loadImages(); }
  Future<void> _loadImages() async { for (var plate in _ishiharaPlates) { if(mounted) await precacheImage(AssetImage(plate['image']), context); } }
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.translate('colorBlindness')), backgroundColor: theme.colorScheme.secondary),
      body: Column(children: [
        Expanded(child: Container(decoration: BoxDecoration(color: theme.cardTheme.color ?? Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: theme.colorScheme.shadow, blurRadius: 15, offset: const Offset(0, 5))]), margin: const EdgeInsets.all(20), padding: const EdgeInsets.all(8),
            child: ClipRRect(borderRadius: BorderRadius.circular(16), child: InteractiveViewer(panEnabled: false, boundaryMargin: const EdgeInsets.all(10), minScale: 0.5, maxScale: 2.5,
                child: Image.asset(_ishiharaPlates[_currentIndex]['image'], fit: BoxFit.contain, errorBuilder: (c,e,s) => Center(child: Text("Rasm topilmadi:\n${_ishiharaPlates[_currentIndex]['image']}", style: TextStyle(color: theme.colorScheme.error)))))))),
        Padding(padding: const EdgeInsets.all(25), child: Column(children: [
          Text(localizations.translate('enterSeenNumber'), style: theme.textTheme.bodyLarge?.copyWith(fontSize: 17, fontWeight: FontWeight.w500)), const SizedBox(height: 20),
          SizedBox(width: 220, child: TextField(controller: _controller, textAlign: TextAlign.center, keyboardType: TextInputType.text,
              decoration: InputDecoration(hintText: "00 / path", suffixIcon: IconButton(icon: Icon(Icons.arrow_forward_rounded, color: theme.colorScheme.secondary, size: 28), onPressed: _checkAnswer), contentPadding: const EdgeInsets.symmetric(vertical: 16)),
              style: theme.textTheme.headlineMedium?.copyWith(color: theme.colorScheme.primary, letterSpacing: 2))), const SizedBox(height: 15),
          Text(localizations.translateWithParams('questionProgress', {'current': '${_currentIndex + 1}', 'total': '${_ishiharaPlates.length}'}), style: theme.textTheme.bodyMedium ),
        ],),),
      ],),);
  }
  void _checkAnswer() {
    if (!mounted) return;
    if (_controller.text.trim().toLowerCase() == _ishiharaPlates[_currentIndex]['answer'].toLowerCase()) _score++;
    if (_currentIndex < _ishiharaPlates.length - 1) { setState(() { _currentIndex++; _controller.clear(); });
    } else { _showResult(); }
  }
  void _showResult() {
    if (!mounted) return;
    final localizations = AppLocalizations.of(context)!; final isGood = _score >= _ishiharaPlates.length - 1;
    final resultData = TestResultData(testNameKey: 'colorBlindness', resultSummaryKey: isGood ? 'colorTestResultNormal' : 'colorTestResultProblem', date: DateTime.now(), isGoodResult: isGood);
    Provider.of<AppState>(context, listen: false).addTestResult(resultData);
    showDialog(context: context, builder: (context) => ResultDialog(
      icon: isGood ? Icons.color_lens_rounded : Icons.warning_amber_rounded, iconColor: isGood ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.tertiary,
      title: localizations.translate(isGood ? 'visionTestGreat' : 'visionTestAttention'),
      message: localizations.translate(isGood ? 'colorTestResultNormal' : 'colorTestResultProblem'),
    ),);
  }
}

// DryEyeTestScreen
class DryEyeTestScreen extends StatefulWidget {
  const DryEyeTestScreen({super.key});
  @override
  State<DryEyeTestScreen> createState() => _DryEyeTestScreenState();
}
class _DryEyeTestScreenState extends State<DryEyeTestScreen> {
  int _currentQuestion = 0; int _totalScore = 0; late List<int?> _answers;
  late final List<Map<String, dynamic>> _questions;
  @override
  void initState() {
    super.initState();
    _questions = [
      {"questionKey": "Koʻzlaringizda qurish yoki quruqlik hissi bormi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Koʻzlaringizni ishqalash istagi bo‘ladimi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Ekranga uzoq tikilganda koʻzlaringizda qichishish seziladi mi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Shamol yoki chang boʻlsa koʻzlaringiz bezovta boʻladimi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Koʻzlaringizda ogʻriq yoki bosim hissi bo‘lganmi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Koʻzlaringizda achishish yoki yonish hissi bormi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Yorugʻlikda koʻzlaringiz noqulaylik sezadimi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Koʻzlaringiz tez charchaydimi (masalan, oʻqish yoki kompyuterda ishlaganda)?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]},
      {"questionKey": "Koʻz yoshlanishi bilan bogʻliq muammolar bormi?", "answerKeys": ["dryEyeOptionNever", "dryEyeOptionSometimes", "dryEyeOptionOften", "dryEyeOptionAlways"], "scores": [0,1,2,3]}
    ];
    _answers = List.filled(_questions.length, null);
  }
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.translate('dryEye')), backgroundColor: theme.colorScheme.tertiary, iconTheme: IconThemeData(color: theme.colorScheme.onTertiary), titleTextStyle: theme.appBarTheme.titleTextStyle?.copyWith(color: theme.colorScheme.onTertiary)),
      body: Column(children: [
        LinearProgressIndicator(value: (_currentQuestion + 1) / _questions.length, minHeight: 8, backgroundColor: theme.colorScheme.surface, color: theme.colorScheme.tertiary),
        Expanded(child: Padding(padding: const EdgeInsets.all(25), child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(localizations.translateWithParams('questionProgress', {'current': '${_currentQuestion + 1}', 'total': '${_questions.length}'}), style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7))), const SizedBox(height: 12),
            Text(localizations.translate(_questions[_currentQuestion]['questionKey']), style: theme.textTheme.headlineMedium?.copyWith(fontSize: 21, height: 1.4, color: theme.colorScheme.onBackground)), const SizedBox(height: 30),
            ...List.generate((_questions[_currentQuestion]['answerKeys'] as List).length, (index) => _buildAnswerOption(index, localizations, theme)),
          ],),),),),
        if (_answers[_currentQuestion] != null && _currentQuestion < _questions.length -1)
          Padding(padding: const EdgeInsets.all(20.0),
            child: ElevatedButton(onPressed: () => _handleAnswer(_answers[_currentQuestion]!, isNextButton: true), child: Text(localizations.translate('next').toUpperCase()), style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50), backgroundColor: theme.colorScheme.tertiary, foregroundColor: theme.colorScheme.onTertiary)),)
      ],),);
  }
  Widget _buildAnswerOption(int index, AppLocalizations localizations, ThemeData theme) {
    final isSelected = _answers[_currentQuestion] == index;
    return Padding(padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(borderRadius: BorderRadius.circular(16), onTap: () => _handleAnswer(index),
        child: AnimatedContainer(duration: const Duration(milliseconds: 200), curve: Curves.easeInOut, width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: isSelected ? theme.colorScheme.tertiary.withOpacity(0.15) : (theme.cardTheme.color ?? theme.colorScheme.surface), borderRadius: BorderRadius.circular(16), border: Border.all(color: isSelected ? theme.colorScheme.tertiary : theme.dividerColor.withOpacity(0.5), width: 1.5), boxShadow: isSelected ? [BoxShadow(color: theme.colorScheme.tertiary.withOpacity(0.2), blurRadius: 8, offset: const Offset(0,3))] : []),
          child: Row(children: [
            Radio<int>(value: index, groupValue: _answers[_currentQuestion], onChanged: (value) { if(value != null) _handleAnswer(value);}, activeColor: theme.colorScheme.tertiary, visualDensity: VisualDensity.compact), const SizedBox(width: 8),
            Expanded(child: Text(localizations.translate((_questions[_currentQuestion]['answerKeys'] as List)[index]), style: theme.textTheme.bodyLarge?.copyWith(fontSize: 15.5, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400, color: isSelected ? theme.colorScheme.tertiary : theme.colorScheme.onSurface))),
          ],),),),);
  }
  void _handleAnswer(int answerIndex, {bool isNextButton = false}) {
    if (!mounted) return;
    int scoreForThisAnswer = (_questions[_currentQuestion]['scores'] as List<int>)[answerIndex];
    setState(() {
      if (!isNextButton) {
        if(_answers[_currentQuestion] != null){
          _totalScore -= (_questions[_currentQuestion]['scores'] as List<int>)[_answers[_currentQuestion]!];
        }
        _answers[_currentQuestion] = answerIndex;
        _totalScore += scoreForThisAnswer;
      }
    });

    if (_answers[_currentQuestion] != null) {
      if (_currentQuestion < _questions.length - 1) {
        if(isNextButton){
          setState(() { _currentQuestion++; });
        }
      } else {
        if(isNextButton || !isNextButton){ _showResult(); }
      }
    } else if (isNextButton && _answers[_currentQuestion] == null) {
      ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text(AppLocalizations.of(context)!.translate('infoCardMessage')), duration: const Duration(seconds: 2)));
    }
  }
  void _showResult() {
    if (!mounted) return;
    final localizations = AppLocalizations.of(context)!; String messageKey; IconData resultIcon; Color iconColor; bool isGood;
    if (_totalScore <= 5) { messageKey = 'dryEyeResultNormal'; resultIcon = Icons.mood_rounded; iconColor = Theme.of(context).colorScheme.secondary; isGood = true;
    } else if (_totalScore <= 12) { messageKey = 'dryEyeResultMild'; resultIcon = Icons.sentiment_satisfied_alt_rounded; iconColor = Theme.of(context).colorScheme.tertiary.withOpacity(0.8); isGood = true;
    } else if (_totalScore <= 20) { messageKey = 'dryEyeResultModerate'; resultIcon = Icons.sentiment_neutral_rounded; iconColor = Theme.of(context).colorScheme.tertiary; isGood = false;
    } else { messageKey = 'dryEyeResultSevere'; resultIcon = Icons.sentiment_very_dissatisfied_rounded; iconColor = Theme.of(context).colorScheme.error; isGood = false;}

    final resultData = TestResultData(testNameKey: 'dryEye', resultSummaryKey: messageKey, date: DateTime.now(), isGoodResult: isGood);
    Provider.of<AppState>(context, listen: false).addTestResult(resultData);

    showDialog(context: context, builder: (context) => ResultDialog(
      icon: resultIcon, iconColor: iconColor,
      title: localizations.translate(isGood ? 'visionTestGreat' : 'visionTestAttention'),
      message: localizations.translate(messageKey),
    ),);
  }
}

// AstigmatismTestScreen
class AstigmatismTestScreen extends StatefulWidget {
  const AstigmatismTestScreen({super.key});
  @override
  State<AstigmatismTestScreen> createState() => _AstigmatismTestScreenState();
}
class _AstigmatismTestScreenState extends State<AstigmatismTestScreen> {
  bool _showInstructions = true;
  void _answer(bool linesEqual) {
    if (!mounted) return; final localizations = AppLocalizations.of(context)!; String resultKey;
    if (linesEqual) { resultKey = 'astigmatismResultNoClear'; } else { resultKey = 'astigmatismResultPossible'; }
    final resultData = TestResultData(testNameKey: 'astigmatism', resultSummaryKey: resultKey, date: DateTime.now(), isGoodResult: linesEqual);
    Provider.of<AppState>(context, listen: false).addTestResult(resultData);
    _showUniversalResultDialog(context, title: localizations.translate('results'), message: localizations.translate(resultKey), icon: linesEqual ? Icons.check_circle_outline_rounded : Icons.error_outline_rounded, iconColor: linesEqual ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.tertiary);
  }
  void _startTest() { if (!mounted) return; setState(() => _showInstructions = false); }
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Scaffold(appBar: AppBar(title: Text(localizations.translate('astigmatism'))),
      body: Center(child: Padding(padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: math.min(MediaQuery.of(context).size.width * 0.7, 280), height: math.min(MediaQuery.of(context).size.width * 0.7, 280), decoration: BoxDecoration(color: theme.cardTheme.color ?? Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: theme.colorScheme.shadow, blurRadius: 10)]), child: CustomPaint(painter: AstigmatismPainter(lineColor: theme.colorScheme.onSurface, dotColor: theme.colorScheme.primary))),
          const SizedBox(height: 40), Text(localizations.translate('linesEqualQuery'), style: theme.textTheme.titleLarge?.copyWith(fontSize: 18, color: theme.colorScheme.onBackground), textAlign: TextAlign.center), const SizedBox(height: 30),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _buildAnswerButton(true, localizations, theme, icon: Icons.thumb_up_alt_rounded, color: theme.colorScheme.secondary), const SizedBox(width: 20),
            _buildAnswerButton(false, localizations, theme, icon: Icons.thumb_down_alt_rounded, color: theme.colorScheme.error),
          ],),
        ],),),),);
  }
  Widget _buildAnswerButton(bool answer, AppLocalizations localizations, ThemeData theme, {required IconData icon, required Color color}) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), backgroundColor: color, foregroundColor: theme.colorScheme.onPrimary),
      onPressed: () => _answer(answer), icon: Icon(icon, size: 22),
      label: Text(answer ? localizations.translate('answerYes') : localizations.translate('answerNo'), style: theme.textTheme.labelLarge?.copyWith(fontSize: 15, color: theme.colorScheme.onPrimary)),
    );
  }
}

class _buildTestInstructionPage {
}
class AstigmatismPainter extends CustomPainter {
  final Color lineColor; final Color dotColor; AstigmatismPainter({required this.lineColor, required this.dotColor});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint() ..color = lineColor ..strokeWidth = size.width / 80 ..strokeCap = StrokeCap.round; final center = Offset(size.width / 2, size.height / 2); final radius = size.width / 2.2;
    for (int i = 0; i < 12; i++) { final angle = (i * 30) * math.pi / 180; final startX = center.dx + (radius * 0.1) * math.cos(angle); final startY = center.dy + (radius * 0.1) * math.sin(angle); final endX = center.dx + radius * math.cos(angle); final endY = center.dy + radius * math.sin(angle); canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint); }
    canvas.drawCircle(center, size.width / 35, Paint()..color = dotColor);
  }
  @override
  bool shouldRepaint(covariant AstigmatismPainter oldDelegate) => oldDelegate.lineColor != lineColor || oldDelegate.dotColor != dotColor;
}

// AmslerGridTestScreen
class AmslerGridTestScreen extends StatefulWidget {
  const AmslerGridTestScreen({super.key});
  @override
  State<AmslerGridTestScreen> createState() => _AmslerGridTestScreenState();
}
class _AmslerGridTestScreenState extends State<AmslerGridTestScreen> {
  bool _showInstructions = true;
  void _answer(bool gridNormal) {
    if (!mounted) return; final localizations = AppLocalizations.of(context)!; String resultKey;
    if (gridNormal) { resultKey = 'amslerResultNormal'; } else { resultKey = 'amslerResultIrregularities'; }
    final resultData = TestResultData(testNameKey: 'amslerGrid', resultSummaryKey: resultKey, date: DateTime.now(), isGoodResult: gridNormal);
    Provider.of<AppState>(context, listen: false).addTestResult(resultData);
    _showUniversalResultDialog(context, title: localizations.translate('results'), message: localizations.translate(resultKey), icon: gridNormal ? Icons.grid_on_rounded : Icons.grid_off_rounded, iconColor: gridNormal ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.error);
  }
  void _startTest() { if (!mounted) return; setState(() => _showInstructions = false); }
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!; final theme = Theme.of(context);
    return Scaffold(appBar: AppBar(title: Text(localizations.translate('amslerGrid'))),
      body: Center(child: Padding(padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: math.min(MediaQuery.of(context).size.width * 0.8, 300), height: math.min(MediaQuery.of(context).size.width * 0.8, 300), decoration: BoxDecoration(color: theme.brightness == Brightness.dark ? Colors.grey.shade800 : Colors.white, border: Border.all(color: theme.dividerColor), boxShadow: [BoxShadow(color: theme.colorScheme.shadow, blurRadius: 10)]), child: CustomPaint(painter: AmslerGridPainter(gridColor: theme.colorScheme.onSurface.withOpacity(0.8), dotColor: theme.colorScheme.primary))),
          const SizedBox(height: 40), Text(localizations.translate('gridNormalQuery'), style: theme.textTheme.titleLarge?.copyWith(fontSize: 18, color: theme.colorScheme.onBackground), textAlign: TextAlign.center), const SizedBox(height: 30),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _buildAnswerButton(true, localizations, theme, icon: Icons.thumb_up_alt_rounded, color: theme.colorScheme.secondary), const SizedBox(width: 20),
            _buildAnswerButton(false, localizations, theme, icon: Icons.thumb_down_alt_rounded, color: theme.colorScheme.error),
          ],),
        ],),),),);
  }
  Widget _buildAnswerButton(bool answer, AppLocalizations localizations, ThemeData theme, {required IconData icon, required Color color}) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), backgroundColor: color, foregroundColor: theme.colorScheme.onPrimary),
      onPressed: () => _answer(answer), icon: Icon(icon, size: 22),
      label: Text(answer ? localizations.translate('answerYes') : localizations.translate('answerNo'), style: theme.textTheme.labelLarge?.copyWith(fontSize: 15, color: theme.colorScheme.onPrimary)),
    );
  }
}
class AmslerGridPainter extends CustomPainter {
  final Color gridColor; final Color dotColor; AmslerGridPainter({required this.gridColor, required this.dotColor});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint() ..color = gridColor ..strokeWidth = 1.0; const int divisions = 20; final double step = size.width / divisions;
    for (int i = 0; i <= divisions; i++) { final pos = i * step; canvas.drawLine(Offset(pos, 0), Offset(pos, size.height), paint); canvas.drawLine(Offset(0, pos), Offset(size.width, pos), paint); }
    final center = Offset(size.width / 2, size.height / 2); final dotPaint = Paint()..color = dotColor ..style = PaintingStyle.fill; canvas.drawCircle(center, size.width / (divisions * 4), dotPaint);
  }
  @override
  bool shouldRepaint(covariant AmslerGridPainter oldDelegate) => oldDelegate.gridColor != gridColor || oldDelegate.dotColor != dotColor;
}

// ---- UNIVERSAL RESULT DIALOG ----
class ResultDialog extends StatelessWidget {
  final IconData icon; final Color iconColor; final String title; final String message;
  const ResultDialog({super.key, required this.icon, required this.iconColor, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); final localizations = AppLocalizations.of(context)!;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), elevation: 5, backgroundColor: theme.dialogTheme.backgroundColor ?? theme.colorScheme.surface,
      child: Padding( padding: const EdgeInsets.all(24.0),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 60, color: iconColor), const SizedBox(height: 20),
          Text(title, style: theme.dialogTheme.titleTextStyle ?? theme.textTheme.headlineSmall?.copyWith(color: iconColor), textAlign: TextAlign.center), const SizedBox(height: 15),
          Text(message, textAlign: TextAlign.center, style: theme.dialogTheme.contentTextStyle ?? theme.textTheme.bodyLarge?.copyWith(height: 1.5)), const SizedBox(height: 25),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.primary, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14)),
            onPressed: () { Navigator.pop(context); },
            child: Text(localizations.translate('ok').toUpperCase(), style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.onPrimary)),
          ),
        ],),),);
  }
}

// Universal _showResultDialog (Astigmatism va Amsler uchun)
void _showUniversalResultDialog(BuildContext context, {required String title, required String message, required IconData icon, required Color iconColor}) {
  showDialog(context: context, builder: (ctx) => ResultDialog(icon: icon, iconColor: iconColor, title: title, message: message));
}