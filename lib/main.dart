
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

const Color primaryColor = Color(0xFF8D7CF6);
const Color darkColor = Color(0xFF10172D);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final savedTheme = prefs.getBool('isDarkMode') ?? true;

  runApp(
    LearnifyApp(
      initialThemeMode: savedTheme ? ThemeMode.dark : ThemeMode.light,
    ),
  );
}

class LearnifyApp extends StatefulWidget {
  final ThemeMode initialThemeMode;

  const LearnifyApp({
    super.key,
    required this.initialThemeMode,
  });

  @override
  State<LearnifyApp> createState() => _LearnifyAppState();
}

class _LearnifyAppState extends State<LearnifyApp> {
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.initialThemeMode;
  }

  Future<void> _toggleTheme() async {
    final newMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;

    setState(() {
      _themeMode = newMode;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', newMode == ThemeMode.dark);
  }

  ThemeData _lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF8F7FF),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
      ),
      fontFamily: 'Roboto',
    );
  }

  ThemeData _darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
      ),
      fontFamily: 'Roboto',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Learnify',
      theme: _lightTheme(),
      darkTheme: _darkTheme(),
      themeMode: _themeMode,
      home: WelcomeScreen(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

// ARKA PLAN

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [
            Color(0xFF10172D),
            Color(0xFF20264A),
            Color(0xFF34305F),
          ]
              : const [
            Color(0xFFF8F7FF),
            Color(0xFFEEF3FF),
            Color(0xFFE9F8F6),
          ],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

// LOGO

class LearnifyLogo extends StatelessWidget {
  const LearnifyLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.auto_awesome,
            color: Colors.white,
            size: 27,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'Learnify',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xFF20243A),
          ),
        ),
      ],
    );
  }
}

// TEMA DEĞİŞTİRME BUTONU

class ThemeToggleButton extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const ThemeToggleButton({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onToggleTheme,
      tooltip: isDark ? 'Açık temaya geç' : 'Koyu temaya geç',
      icon: Icon(
        isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
        color: isDark ? Colors.amber : primaryColor,
        size: 27,
      ),
    );
  }
}

// ORTAK GİRİŞ ALANI

Widget buildInput(
    BuildContext context,
    String hint,
    IconData icon, {
      bool obscure = false,
      TextInputType keyboardType = TextInputType.text,
    }) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  return TextField(
    obscureText: obscure,
    keyboardType: keyboardType,
    style: TextStyle(
      color: isDark ? Colors.white : const Color(0xFF252B40),
    ),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: isDark
            ? const Color(0xFFBFC8E8)
            : const Color(0xFF788099),
      ),
      prefixIcon: Icon(
        icon,
        color: primaryColor,
      ),
      filled: true,
      fillColor: isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.white.withValues(alpha: 0.85),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xFFE2E1F0),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: primaryColor,
          width: 1.5,
        ),
      ),
    ),
  );
}

// ORTAK ANA BUTON

Widget buildMainButton(String text, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 56,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

// AÇILIŞ EKRANI

class WelcomeScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const WelcomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final textColor =
    isDark ? Colors.white : const Color(0xFF20243A);

    final subtitleColor =
    isDark ? const Color(0xFFD5D2FF) : const Color(0xFF626A83);

    return Scaffold(
      body: AppBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: ThemeToggleButton(
                    isDark: isDark,
                    onToggleTheme: onToggleTheme,
                  ),
                ),
                const SizedBox(height: 55),

                const LearnifyLogo(),

                const SizedBox(height: 65),

                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.13),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    size: 85,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 38),

                Text(
                  'Bilgini geliştir,\nyeni beceriler kazan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 29,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  'Öğrenmeye başla, kendine yeni bir yol çiz.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: subtitleColor,
                  ),
                ),

                const SizedBox(height: 55),

                buildMainButton(
                  'Hemen Başla',
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RegisterScreen(
                          isDark: isDark,
                          onToggleTheme: onToggleTheme,
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 18),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoginScreen(
                          isDark: isDark,
                          onToggleTheme: onToggleTheme,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Zaten hesabım var • Giriş Yap',
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// KAYIT EKRANI

class RegisterScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const RegisterScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final textColor =
    isDark ? Colors.white : const Color(0xFF20243A);

    final subtitleColor =
    isDark ? const Color(0xFFD5D2FF) : const Color(0xFF626A83);

    return Scaffold(
      body: AppBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: textColor),
                  ),
                  ThemeToggleButton(
                    isDark: isDark,
                    onToggleTheme: onToggleTheme,
                  ),
                ],
              ),

              const SizedBox(height: 20),
              const Center(child: LearnifyLogo()),
              const SizedBox(height: 40),

              Text(
                'Aramıza Katıl!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Öğrenme yolculuğuna bugün başla.',
                style: TextStyle(color: subtitleColor),
              ),

              const SizedBox(height: 35),

              buildInput(context, 'Ad Soyad', Icons.person_outline),
              const SizedBox(height: 17),

              buildInput(
                context,
                'E-posta adresi',
                Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 17),

              buildInput(
                context,
                'Şifre',
                Icons.lock_outline,
                obscure: true,
              ),

              const SizedBox(height: 30),

              buildMainButton(
                'Hesap Oluştur',
                    () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(
                        isDark: isDark,
                        onToggleTheme: onToggleTheme,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoginScreen(
                          isDark: isDark,
                          onToggleTheme: onToggleTheme,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Zaten hesabın var mı? Giriş Yap',
                    style: TextStyle(color: textColor),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

// GİRİŞ EKRANI

class LoginScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const LoginScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final textColor =
    isDark ? Colors.white : const Color(0xFF20243A);

    final subtitleColor =
    isDark ? const Color(0xFFD5D2FF) : const Color(0xFF626A83);

    return Scaffold(
      body: AppBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: textColor),
                  ),
                  ThemeToggleButton(
                    isDark: isDark,
                    onToggleTheme: onToggleTheme,
                  ),
                ],
              ),

              const SizedBox(height: 20),
              const Center(child: LearnifyLogo()),
              const SizedBox(height: 40),

              Text(
                'Tekrar Hoş Geldin!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Öğrenmeye kaldığın yerden devam et.',
                style: TextStyle(color: subtitleColor),
              ),

              const SizedBox(height: 35),

              buildInput(
                context,
                'E-posta adresi',
                Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 17),

              buildInput(
                context,
                'Şifre',
                Icons.lock_outline,
                obscure: true,
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Şifre yenileme özelliğini ekleyeceğiz.',
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Şifremi Unuttum?',
                    style: TextStyle(color: primaryColor),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              buildMainButton(
                'Giriş Yap',
                    () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(
                        isDark: isDark,
                        onToggleTheme: onToggleTheme,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RegisterScreen(
                          isDark: isDark,
                          onToggleTheme: onToggleTheme,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Hesabın yok mu? Kayıt Ol',
                    style: TextStyle(color: textColor),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();


  final List<Map<String, dynamic>> categories = const [
    {
      'name': 'Programlama Dilleri',
      'description': 'Python, Java ve C ile kodlamayı öğren.',
      'icon': Icons.code_rounded,
      'color': Color(0xFF8D7CF6),
    },
    {
      'name': 'Web Geliştirme',
      'description': 'HTML, CSS ve JavaScript ile web siteleri tasarla.',
      'icon': Icons.web_rounded,
      'color': Color(0xFF36B8A0),
    },
    {
      'name': 'Mobil Geliştirme',
      'description': 'Flutter ve Dart ile mobil uygulamalar geliştir.',
      'icon': Icons.phone_android_rounded,
      'color': Color(0xFF5B9BEB),
    },
    {
      'name': 'Veritabanı',
      'description': 'SQL ve veritabanı yönetimini keşfet.',
      'icon': Icons.storage_rounded,
      'color': Color(0xFFE5A34B),
    },
    {
      'name': 'Veri Bilimi ve Yapay Zekâ',
      'description': 'Verileri analiz et, yapay zekâyı keşfet.',
      'icon': Icons.psychology_rounded,
      'color': Color(0xFFE17CA8),
    },
    {
      'name': 'Algoritmalar',
      'description': 'Problem çözme ve veri yapıları becerilerini geliştir.',
      'icon': Icons.account_tree_rounded,
      'color': Color(0xFF49A9B8),
    },
  ];


  final Map<String, List<String>> courses = const {
    'Programlama Dilleri': [
      'Python', 'Java', 'C', 'C++', 'C#', 'JavaScript',
    ],
    'Web Geliştirme': [
      'HTML', 'CSS', 'JavaScript', 'React', 'PHP', 'TypeScript',
    ],
    'Mobil Geliştirme': [
      'Flutter', 'Dart', 'Kotlin', 'Swift',
    ],
    'Veritabanı': [
      'SQL', 'MySQL', 'SQL Server', 'PostgreSQL',
    ],
    'Veri Bilimi ve Yapay Zekâ': [
      'Python ile Veri Analizi',
      'Makine Öğrenmesi',
      'Yapay Zekâ Temelleri',
    ],
    'Algoritmalar': [
      'Algoritma Temelleri',
      'Veri Yapıları',
      'Akış Şemaları',
    ],
  };

  List<Map<String, dynamic>> get filteredCategories {
    final query = searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      return categories;
    }

    return categories.where((category) {
      final name = (category['name'] as String).toLowerCase();
      final description =
      (category['description'] as String).toLowerCase();

      final categoryCourses =
          courses[category['name']] ?? [];

      return name.contains(query) ||
          description.contains(query) ||
          categoryCourses.any(
                (course) => course.toLowerCase().contains(query),
          );
    }).toList();
  }

  List<Map<String, String>> get filteredCourses {
    final query = searchController.text.trim().toLowerCase();

    final results = <Map<String, String>>[];

    if (query.isEmpty) {
      return results;
    }

    courses.forEach((category, courseList) {
      for (final course in courseList) {
        if (course.toLowerCase().contains(query)) {
          results.add({
            'course': course,
            'category': category,
          });
        }
      }
    });

    return results;
  }

  void openCourse(String courseName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LevelSelectionScreen(
          courseName: courseName,
        ),
      ),
    );
  }

  void openCategory(Map<String, dynamic> category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryCoursesScreen(
          categoryName: category['name'] as String,
          courseList: courses[category['name']] ?? [],
          isDark: widget.isDark,
          onToggleTheme: widget.onToggleTheme,
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;

    final textColor =
    isDark ? Colors.white : const Color(0xFF20243A);

    final subtitleColor = isDark
        ? const Color(0xFFD5D2FF)
        : const Color(0xFF626A83);

    final visibleCategories = filteredCategories;
    final visibleCourses = filteredCourses;
    final isSearching = searchController.text.trim().isNotEmpty;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const LearnifyLogo(),
                    ThemeToggleButton(
                      isDark: isDark,
                      onToggleTheme: widget.onToggleTheme,
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Text(
                  'Merhaba! 👋',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  'Bugün ne öğrenmek istersin?',
                  style: TextStyle(
                    fontSize: 15,
                    color: subtitleColor,
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: searchController,
                  onChanged: (_) {
                    setState(() {});
                  },
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Kurs veya konu ara...',
                    hintStyle: TextStyle(color: subtitleColor),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: primaryColor,
                    ),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                      icon: Icon(
                        Icons.close,
                        color: subtitleColor,
                      ),
                      onPressed: () {
                        searchController.clear();
                        setState(() {});
                      },
                    )
                        : null,
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.white.withValues(alpha: 0.85),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                DailyGoalCard(isDark: isDark),

                const SizedBox(height: 30),

                Text(
                  'Keşfet',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'İlgi alanına uygun bir kategori seç.',
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 17),


                if (isSearching)
                  if (visibleCourses.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 35),
                      child: Center(
                        child: Text(
                          'Aradığın kurs bulunamadı.',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  else
                    Column(
                      children: visibleCourses.map((course) {
                        return Card(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.07)
                              : Colors.white.withValues(alpha: 0.9),
                          child: ListTile(
                            leading: const Icon(
                              Icons.menu_book_rounded,
                              color: primaryColor,
                            ),
                            title: Text(
                              course['course']!,
                              style: TextStyle(
                                color: textColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              course['category']!,
                              style: TextStyle(color: subtitleColor),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: subtitleColor,
                            ),
                            onTap: () => openCourse(course['course']!),
                          ),
                        );
                      }).toList(),
                    )
                else if (visibleCategories.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(25),
                      child: Text('Kategori bulunamadı.'),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: visibleCategories.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 13,
                      mainAxisSpacing: 13,
                      childAspectRatio: 0.90,
                    ),
                    itemBuilder: (context, index) {
                      final category = visibleCategories[index];
                      final categoryColor = category['color'] as Color;

                      return InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => openCategory(category),
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.07)
                                : Colors.white.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white12
                                  : const Color(0xFFE8E5F5),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: categoryColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Icon(
                                  category['icon'] as IconData,
                                  color: categoryColor,
                                  size: 25,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                category['name'] as String,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                category['description'] as String,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: subtitleColor,
                                  fontSize: 11,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),


                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class CategoryCoursesScreen extends StatelessWidget {
final String categoryName;
final List<String> courseList;
final bool isDark;
final VoidCallback onToggleTheme;

const CategoryCoursesScreen({
super.key,
required this.categoryName,
required this.courseList,
required this.isDark,
required this.onToggleTheme,
});

@override
Widget build(BuildContext context) {
final textColor =
isDark ? Colors.white : const Color(0xFF20243A);

final subtitleColor =
isDark ? const Color(0xFFD5D2FF) : const Color(0xFF626A83);

return Scaffold(
body: AppBackground(
child: SafeArea(
child: Padding(
padding: const EdgeInsets.all(22),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
IconButton(
onPressed: () => Navigator.pop(context),
icon: Icon(
Icons.arrow_back,
color: textColor,
),
),
const SizedBox(width: 8),
Expanded(
child: Text(
categoryName,
style: TextStyle(
fontSize: 21,
fontWeight: FontWeight.bold,
color: textColor,
),
),
),
ThemeToggleButton(
isDark: isDark,
onToggleTheme: onToggleTheme,
),
],
),

const SizedBox(height: 20),

Text(
'Bir kurs seç ve öğrenmeye başla!',
style: TextStyle(
fontSize: 15,
color: subtitleColor,
),
),

const SizedBox(height: 22),

Expanded(
child: ListView.builder(
itemCount: courseList.length,
itemBuilder: (context, index) {
return Card(
color: isDark
? Colors.white.withValues(alpha: 0.08)
: Colors.white,
margin: const EdgeInsets.only(bottom: 13),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(17),
),
  child: ListTile(
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 9,
    ),
    leading: CircleAvatar(
      backgroundColor: primaryColor.withValues(alpha: 0.15),
      child: const Icon(
        Icons.menu_book_rounded,
        color: primaryColor,
      ),
    ),
    title: Text(
      courseList[index],
      style: TextStyle(
        color: textColor,
        fontWeight: FontWeight.bold,
      ),
    ),
    trailing: const Icon(
      Icons.arrow_forward_ios_rounded,
      size: 17,
      color: primaryColor,
    ),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LevelSelectionScreen(
            courseName: courseList[index],
          ),
        ),
      );
    },
  ),
);
},
),
),
],
),
),
),
),
);
}
}


class LevelSelectionScreen extends StatelessWidget {
  final String courseName;

  const LevelSelectionScreen({
    super.key,
    required this.courseName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkColor,
      appBar: AppBar(
        backgroundColor: darkColor,
        foregroundColor: Colors.white,
        title: Text(courseName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),

            const Text(
              'Seviyeni Belirle',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Öğrenme yolculuğuna hangi seviyeden başlamak istersin?',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            if (courseName == 'SQL Server')
              Card(
                color: primaryColor.withValues(alpha: 0.13),
                margin: const EdgeInsets.only(bottom: 25),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: primaryColor.withValues(alpha: 0.4),
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0x338D7CF6),
                    child: Icon(
                      Icons.install_desktop_rounded,
                      color: primaryColor,
                    ),
                  ),
                  title: const Text(
                    'Kuruluma Başla',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'SQL Server ve SSMS kurulum rehberini incele.',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white70,
                    size: 16,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SqlSetupGuideScreen(),
                      ),
                    );
                  },
                ),
              ),

            _levelCard(
              context,
              'Kolay Seviye',
              'Temel bilgilerle öğrenmeye başla.',
              Icons.eco_rounded,
              const Color(0xFF4CAF83),
            ),

            _levelCard(
              context,
              'Orta Seviye',
              'Bilgilerini geliştir ve pekiştir.',
              Icons.trending_up_rounded,
              const Color(0xFF8D7CF6),
            ),

            _levelCard(
              context,
              'Zor Seviye',
              'Kendini daha ileri konularda dene.',
              Icons.rocket_launch_rounded,
              const Color(0xFFFF9F68),
            ),
          ],
        ),
      ),
    );
  }

  Widget _levelCard(
      BuildContext context,
      String title,
      String description,
      IconData icon,
      Color color,
      ) {
    return Card(
      color: Colors.white.withValues(alpha: 0.08),
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.18),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          color: Colors.white70,
          size: 17,
        ),
        onTap: () {
          if (courseName == 'SQL Server') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SqlServerCourseScreen(
                  levelTitle: title,
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$courseName kursunu sırayla ekleyeceğiz!'),
              ),
            );
          }
        },
      ),
    );
  }
}


class SqlSetupGuideScreen extends StatelessWidget {
  const SqlSetupGuideScreen({super.key});

  Widget guideStep(
      int number,
      String title,
      String description,
      IconData icon,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: primaryColor.withValues(alpha: 0.2),
            child: Text(
              '$number',
              style: const TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: primaryColor, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkColor,
      appBar: AppBar(
        backgroundColor: darkColor,
        foregroundColor: Colors.white,
        title: const Text('SQL Server Kurulum Rehberi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Kuruluma Hoş Geldin!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'SQL derslerinde uygulama yapabilmek için '
                'bilgisayarına gerekli programları kurmalısın.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 24),

          guideStep(
            1,
            'SQL Server Nedir?',
            'SQL Server, Microsoft tarafından geliştirilen '
                'bir ilişkisel veritabanı yönetim sistemidir. '
                'Verileri saklamak, düzenlemek ve sorgulamak için kullanılır.',
            Icons.storage_rounded,
          ),

          guideStep(
            2,
            'SQL Server Developer Kurulumu',
            'Microsoft SQL Server resmi indirme sayfasından '
                'Developer sürümünü indir. Kurulum sırasında '
                'Database Engine Services bileşeninin seçili '
                'olduğundan emin ol. Kurulumu tamamla.',
            Icons.download_rounded,
          ),

          guideStep(
            3,
            'SSMS Kurulumu',
            'SQL Server Management Studio (SSMS), '
                'veritabanlarını yönetmek ve SQL komutlarını '
                'yazmak için kullanılan arayüz programıdır. '
                'Microsoft resmi SSMS indirme sayfasından indirip kur.',
            Icons.desktop_windows_rounded,
          ),

          guideStep(
            4,
            'SQL Server Bağlantısı',
            'SSMS programını aç. Server type bölümünde '
                'Database Engine seçili olsun. Server name alanına '
                'kurulumuna göre localhost veya .\\SQLEXPRESS yaz. '
                'Authentication bölümünde Windows Authentication '
                'seçeneğini kullanarak Connect butonuna bas.',
            Icons.link_rounded,
          ),

          guideStep(
            5,
            'İlk Veritabanını Oluştur',
            'Bağlantı başarılı olduğunda New Query butonuna bas. '
                'Aşağıdaki komutu yaz ve Execute butonuna tıkla:',
            Icons.code_rounded,
          ),

          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: primaryColor.withValues(alpha: 0.4),
              ),
            ),
            child: const SelectableText(
              'CREATE DATABASE LearnifyDB;\n'
                  'GO',
              style: TextStyle(
                color: Color(0xFF8DDBBD),
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0x334CAF83),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  color: Color(0xFF4CAF83),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Tebrikler! Kurulumunu tamamladıktan sonra '
                        'Kolay Seviye derslerine geçerek SQL öğrenmeye başlayabilirsin.',
                    style: TextStyle(
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class SqlServerCourseScreen extends StatelessWidget {
  final String levelTitle;

  const SqlServerCourseScreen({
    super.key,
    required this.levelTitle,
  });

  final List<String> easyLessons = const [
    'Veritabanı Nedir?',
    'Tablo, Satır ve Sütun Kavramları',
    'SQL Nedir?',
    'SQL Server Nedir?',
    'SQL Server Management Studio (SSMS)',
    'İlk Veritabanımızı Oluşturalım',
    'CREATE DATABASE Komutu',
    'CREATE TABLE Komutu',
    'Veri Türleri',
    'INSERT INTO Komutu',
    'SELECT Komutu',
    'WHERE Komutu',
    'ORDER BY Komutu',
    'DISTINCT Komutu',
  ];

  final List<String> mediumLessons = const [
    'UPDATE Komutu',
    'DELETE Komutu',
    'LIKE Operatörü',
    'IN ve BETWEEN Operatörleri',
    'COUNT, SUM ve AVG Fonksiyonları',
    'MIN ve MAX Fonksiyonları',
    'GROUP BY Komutu',
    'HAVING Komutu',
    'JOIN İşlemleri',
  ];

  final List<String> hardLessons = const [
    'Alt Sorgular (Subquery)',
    'İleri Seviye JOIN İşlemleri',
    'VIEW Kullanımı',
    'Stored Procedures',
    'Transaction İşlemleri',
    'Index Kavramı',
    'Öğrenci Otomasyonu Projesi',
  ];

  Future<Map<String, dynamic>> loadCourseProgress() async {
    final prefs = await SharedPreferences.getInstance();

    final allLessons = [
      ...easyLessons,
      ...mediumLessons,
      ...hardLessons,
    ];

    int completedLessons = 0;
    int attemptedQuizzes = 0;
    int totalQuizScore = 0;

    for (final lesson in allLessons) {
      final tasks = prefs.getStringList('sql_tasks_$lesson') ?? [];

      if (tasks.isNotEmpty && tasks.every((task) => task == 'true')) {
        completedLessons++;
      }

      final quizKey = 'sql_quiz_last_$lesson';

      if (prefs.containsKey(quizKey)) {
        attemptedQuizzes++;
        totalQuizScore += prefs.getInt(quizKey) ?? 0;
      }
    }

    final averageQuiz = attemptedQuizzes > 0
        ? (totalQuizScore / attemptedQuizzes).round()
        : 0;

    return {
      'completed': completedLessons,
      'total': allLessons.length,
      'quizzes': attemptedQuizzes,
      'average': averageQuiz,
    };
  }

  @override
  Widget build(BuildContext context) {
    List<String> lessons;

    if (levelTitle == 'Kolay Seviye') {
      lessons = easyLessons;
    } else if (levelTitle == 'Orta Seviye') {
      lessons = mediumLessons;
    } else {
      lessons = hardLessons;
    }

    return Scaffold(
      backgroundColor: darkColor,
      appBar: AppBar(
        backgroundColor: darkColor,
        foregroundColor: Colors.white,
        title: const Text('SQL Server Eğitimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              levelTitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Konuları sırayla öğrenerek SQL Server becerilerini geliştir.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 18),

            FutureBuilder<Map<String, dynamic>>(
              future: loadCourseProgress(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final progress = snapshot.data!;
                final completed = progress['completed'] as int;
                final total = progress['total'] as int;
                final quizzes = progress['quizzes'] as int;
                final average = progress['average'] as int;

                final percentage = completed / total;

                return Container(
                  padding: const EdgeInsets.all(18),
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: primaryColor.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kurs İlerlemen',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Tamamlanan Dersler',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            '$completed / $total',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 9),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: percentage,
                          minHeight: 9,
                          backgroundColor: Colors.white12,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            primaryColor,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '%${(percentage * 100).round()} tamamlandı',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.quiz_outlined,
                                  color: primaryColor,
                                  size: 22,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '$quizzes / $total',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  'Çözülen Quiz',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.bar_chart_rounded,
                                  color: primaryColor,
                                  size: 22,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '%$average',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  'Quiz Ortalaması',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),

            Expanded(
              child: ListView.builder(
                itemCount: lessons.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white.withValues(alpha: 0.08),
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: primaryColor.withValues(alpha: 0.18),
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        lessons[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white70,
                        size: 16,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SqlLessonScreen(
                              lessonTitle: lessons[index],
                              lessonNumber: index + 1,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SqlLessonScreen extends StatelessWidget {
final String lessonTitle;
final int lessonNumber;

const SqlLessonScreen({
super.key,
required this.lessonTitle,
required this.lessonNumber,
});
String get lessonDescription {
  final descriptions = <String, String>{
    'Veritabanı Nedir?':
    'Veritabanının ne olduğunu, neden kullanıldığını ve bilgilerin nasıl saklandığını öğreneceksin.',
    'Tablo, Satır ve Sütun Kavramları':
    'Veritabanlarında tabloların, satırların ve sütunların ne işe yaradığını öğreneceksin.',
    'SQL Nedir?':
    'SQL dilinin ne olduğunu ve veritabanlarıyla iletişim kurmak için nasıl kullanıldığını öğreneceksin.',
    'SQL Server Nedir?':
    'Microsoft SQL Server sistemini ve veritabanı yönetimindeki görevini tanıyacaksın.',
    'SQL Server Management Studio (SSMS)':
    'SSMS arayüzünü, sorgu penceresini ve veritabanı bağlantısını tanıyacaksın.',
    'İlk Veritabanımızı Oluşturalım':
    'İlk veritabanını oluşturmayı ve SQL Server üzerinde kullanmayı öğreneceksin.',
    'CREATE DATABASE Komutu':
    'CREATE DATABASE komutuyla yeni bir veritabanı oluşturmayı öğreneceksin.',
    'CREATE TABLE Komutu':
    'CREATE TABLE komutuyla veritabanı içinde tablolar oluşturmayı öğreneceksin.',
    'Veri Türleri':
    'SQL Server veri türlerini ve hangi veriler için kullanıldıklarını öğreneceksin.',
    'INSERT INTO Komutu':
    'INSERT INTO komutuyla tablolara yeni kayıtlar eklemeyi öğreneceksin.',
    'SELECT Komutu':
    'SELECT komutuyla tablolardaki verileri görüntülemeyi öğreneceksin.',
    'WHERE Komutu':
    'WHERE koşuluyla istediğin özellikteki kayıtları filtrelemeyi öğreneceksin.',
    'ORDER BY Komutu':
    'ORDER BY ile sorgu sonuçlarını artan veya azalan şekilde sıralayacaksın.',
    'DISTINCT Komutu':
    'DISTINCT ile tekrar eden kayıtları sonuçlardan çıkarmayı öğreneceksin.',
    'UPDATE Komutu':
    'UPDATE komutuyla tablolardaki mevcut kayıtları güncelleyeceksin.',
    'DELETE Komutu':
    'DELETE komutuyla tablolardan belirli kayıtları sileceksin.',
    'LIKE Operatörü':
    'LIKE operatörüyle belirli karakter veya kelimeleri içeren kayıtları arayacaksın.',
    'IN ve BETWEEN Operatörleri':
    'IN ve BETWEEN kullanarak birden fazla değeri veya belirli aralıkları filtreleyeceksin.',
    'COUNT, SUM ve AVG Fonksiyonları':
    'COUNT, SUM ve AVG fonksiyonlarıyla sayma, toplama ve ortalama hesaplamaları yapacaksın.',
    'MIN ve MAX Fonksiyonları':
    'MIN ve MAX fonksiyonlarıyla en küçük ve en büyük değerleri bulacaksın.',
    'GROUP BY Komutu':
    'GROUP BY ile kayıtları belirli alanlara göre gruplandıracaksın.',
    'HAVING Komutu':
    'HAVING ile gruplandırılmış veriler üzerinde koşul uygulayacaksın.',
    'JOIN İşlemleri':
    'JOIN kullanarak birden fazla tablodaki ilişkili verileri birleştireceksin.',
    'Alt Sorgular (Subquery)':
    'Bir SQL sorgusunun içinde başka bir sorgu kullanmayı öğreneceksin.',
    'İleri Seviye JOIN İşlemleri':
    'INNER JOIN, LEFT JOIN, RIGHT JOIN ve FULL JOIN işlemlerini daha ayrıntılı öğreneceksin.',
    'VIEW Kullanımı':
    'VIEW ile sorgularını sanal tablolar olarak kaydetmeyi öğreneceksin.',
    'Stored Procedures':
    'Stored Procedure oluşturarak tekrar kullanılabilir SQL komutları hazırlayacaksın.',
    'Transaction İşlemleri':
    'Transaction ile birden fazla veritabanı işlemini kontrollü şekilde yöneteceksin.',
    'Index Kavramı':
    'Index yapısının sorgu performansını nasıl etkilediğini öğreneceksin.',
    'Öğrenci Otomasyonu Projesi':
    'Öğrenci otomasyonu projesinde öğrendiğin SQL komutlarını birlikte kullanacaksın.',
  };

  return descriptions[lessonTitle] ??
      'Bu derste $lessonTitle konusunu örneklerle öğreneceksin.';
}

List<Map<String, String>> get lessonContent {
  final contents = <String, List<Map<String, String>>>{
    'Veritabanı Nedir?': [
      {
        'title': '1. Veritabanı nedir?',
        'description': 'Veritabanı, bilgilerin düzenli bir şekilde saklandığı ve gerektiğinde erişilebildiği yapıdır. Örneğin bir okulun öğrenci bilgileri veritabanında tutulabilir.',
      },
      {
        'title': '2. Neden kullanılır?',
        'description': 'Bilgileri düzenlemek, aramak, güncellemek ve gerektiğinde silmek için kullanılır. Böylece büyük miktarda bilgi daha kolay yönetilir.',
      },
      {
        'title': '3. Günlük hayattan örnek',
        'description': 'Bir okul sisteminde öğrencilerin numarası, adı, soyadı ve notları saklanabilir. Bu bilgiler bir veritabanında tutulur.',
      },
    ],
    'Tablo, Satır ve Sütun Kavramları': [
      {
        'title': '1. Tablo nedir?',
        'description': 'Tablo, veritabanındaki bilgilerin satır ve sütunlar halinde tutulduğu yapıdır. Örneğin Ogrenciler tablosu öğrenci bilgilerini saklar.',
      },
      {
        'title': '2. Satır ve sütun nedir?',
        'description': 'Sütun, tutulacak bilgi türünü belirtir. Satır ise tek bir kaydı temsil eder. Örneğin Ad bir sütundur, Ali isimli öğrenci bir satırdır.',
      },
      {
        'title': '3. Örnek tablo',
        'description': 'Ogrenciler tablosunda Id, Ad ve Yas sütunları bulunabilir. Her öğrenci bu tabloda ayrı bir satır olarak yer alır.',
      },
    ],
    'SQL Nedir?': [
      {
        'title': '1. SQL nedir?',
        'description': 'SQL, ilişkisel veritabanlarında veri oluşturmak, okumak, güncellemek ve silmek için kullanılan sorgulama dilidir.',
      },
      {
        'title': '2. SQL ne işe yarar?',
        'description': 'Veritabanına hangi işlemi yapmak istediğimizi SQL komutlarıyla bildiririz. Örneğin SELECT verileri görüntüler.',
      },
      {
        'title': '3. Küçük bir örnek',
        'description': 'SELECT * FROM Ogrenciler; komutu Ogrenciler tablosundaki bütün sütunları ve kayıtları listeler.',
      },
    ],
    'SQL Server Nedir?': [
      {
        'title': '1. SQL Server nedir?',
        'description': 'Microsoft SQL Server, ilişkisel veritabanlarını oluşturmak ve yönetmek için kullanılan bir veritabanı yönetim sistemidir.',
      },
      {
        'title': '2. Ne işe yarar?',
        'description': 'Verileri saklamamızı, sorgulamamızı, güncellememizi ve güvenli şekilde yönetmemizi sağlar.',
      },
      {
        'title': '3. SQL ile ilişkisi',
        'description': 'SQL sorguları kullanarak SQL Server üzerindeki veritabanlarıyla iletişim kurabiliriz.',
      },
    ],
    'SQL Server Management Studio (SSMS)': [
      {
        'title': '1. SSMS nedir?',
        'description': 'SQL Server Management Studio, SQL Server veritabanlarını grafiksel bir arayüz üzerinden yönetmemizi sağlayan araçtır.',
      },
      {
        'title': '2. Ne işe yarar?',
        'description': 'Veritabanlarını görüntüleyebilir, tablolar oluşturabilir ve New Query penceresinde SQL komutları çalıştırabiliriz.',
      },
      {
        'title': '3. İlk kullanım',
        'description': 'SQL Server bağlantısı kurulduktan sonra Object Explorer bölümünden veritabanlarını görebilir, New Query seçeneğiyle sorgu yazabilirsin.',
      },
    ],
    'İlk Veritabanımızı Oluşturalım': [
      {
        'title': '1. İlk veritabanımız',
        'description': 'Örneklerimizde okul bilgilerini saklamak için OkulDB adında bir veritabanı oluşturacağız.',
      },
      {
        'title': '2. Oluşturma komutu',
        'description': 'CREATE DATABASE OkulDB; komutu OkulDB isimli yeni bir veritabanı oluşturur.',
      },
      {
        'title': '3. Kontrol etme',
        'description': 'Komutu çalıştırdıktan sonra Object Explorer bölümündeki Databases klasörünü yenileyerek OkulDB veritabanını görebilirsin.',
      },
    ],
    'CREATE DATABASE Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'CREATE DATABASE komutu yeni bir veritabanı oluşturmak için kullanılır.',
      },
      {
        'title': '2. Kullanımı',
        'description': 'Önce CREATE DATABASE yazılır, ardından oluşturulacak veritabanının adı belirtilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'CREATE DATABASE OkulDB; komutu OkulDB isimli veritabanını oluşturur.',
      },
    ],
    'CREATE TABLE Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'CREATE TABLE komutu, veritabanı içerisinde yeni bir tablo oluşturur.',
      },
      {
        'title': '2. Sütunları belirleme',
        'description': 'Tablo oluştururken sütun adlarını ve veri türlerini belirtiriz. Örneğin Id INT, Ad NVARCHAR(50) olabilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'CREATE TABLE Ogrenciler (Id INT, Ad NVARCHAR(50)); komutu iki sütunlu bir tablo oluşturur.',
      },
    ],
    'Veri Türleri': [
      {
        'title': '1. Veri türü nedir?',
        'description': 'Veri türleri, bir sütunda hangi türde bilginin saklanabileceğini belirler.',
      },
      {
        'title': '2. Sık kullanılan türler',
        'description': 'INT tam sayılar, DECIMAL ondalıklı sayılar, NVARCHAR metinler, DATE tarihler için kullanılır.',
      },
      {
        'title': '3. Örnek',
        'description': 'CREATE TABLE Ogrenciler (Id INT, Ad NVARCHAR(50), DogumTarihi DATE);',
      },
    ],
    'INSERT INTO Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'INSERT INTO komutu tabloya yeni kayıt eklemek için kullanılır.',
      },
      {
        'title': '2. Kullanımı',
        'description': 'Önce tablo adı, ardından değer eklenecek sütunlar yazılır. VALUES bölümünde eklenecek bilgiler belirtilir.',
      },
      {
        'title': '3. Örnek',
        'description': "INSERT INTO Ogrenciler (Id, Ad) VALUES (1, N'Ayşe');",
      },
    ],
    'SELECT Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'SELECT komutu tablolardaki verileri görüntülemek için kullanılır.',
      },
      {
        'title': '2. Yıldız (*) işareti',
        'description': 'SELECT * ifadesi tablodaki bütün sütunları seçer. Belirli sütunları seçmek için sütun adlarını yazabilirsin.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT Ad, Yas FROM Ogrenciler; komutu yalnızca Ad ve Yas sütunlarını listeler.',
      },
    ],
    'WHERE Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'WHERE, sorgu sonuçlarını belirli bir koşula göre filtreler.',
      },
      {
        'title': '2. Karşılaştırma operatörleri',
        'description': '= eşittir, > büyüktür, < küçüktür, >= büyük veya eşittir, <= küçük veya eşittir anlamına gelir.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT * FROM Ogrenciler WHERE Yas > 18; komutu yaşı 18’den büyük öğrencileri listeler.',
      },
    ],
    'ORDER BY Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'ORDER BY, sorgu sonuçlarını belirli bir sütuna göre sıralar.',
      },
      {
        'title': '2. ASC ve DESC',
        'description': 'ASC küçükten büyüğe veya A’dan Z’ye sıralar. DESC büyükten küçüğe veya Z’den A’ya sıralar.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT * FROM Ogrenciler ORDER BY Ad ASC; komutu öğrencileri ada göre alfabetik sıralar.',
      },
    ],
    'DISTINCT Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'DISTINCT, sorgu sonucundaki tekrar eden değerleri tekilleştirir.',
      },
      {
        'title': '2. Kullanımı',
        'description': 'SELECT kelimesinden sonra DISTINCT yazılır ve ardından tekilleştirmek istediğin sütun belirtilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT DISTINCT Sehir FROM Ogrenciler; komutu şehirleri tekrar etmeden listeler.',
      },
    ],
    'UPDATE Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'UPDATE, tabloda bulunan mevcut kayıtların değerlerini değiştirmek için kullanılır.',
      },
      {
        'title': '2. SET ve WHERE',
        'description': 'SET değiştirilecek sütunu ve yeni değeri belirtir. WHERE ise hangi kayıtların değişeceğini seçer.',
      },
      {
        'title': '3. Örnek',
        'description': "UPDATE Ogrenciler SET Ad = N'Zeynep' WHERE Id = 1;",
      },
    ],
    'DELETE Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'DELETE, tablodan kayıt silmek için kullanılır.',
      },
      {
        'title': '2. WHERE kullanımı',
        'description': 'WHERE ile hangi kayıtların silineceğini belirleyebilirsin. WHERE kullanılmazsa tablodaki tüm kayıtlar silinebilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'DELETE FROM Ogrenciler WHERE Id = 1; komutu Id değeri 1 olan kaydı siler.',
      },
    ],
    'LIKE Operatörü': [
      {
        'title': '1. Komutun amacı',
        'description': 'LIKE, metinlerde belirli bir karakter veya desen aramak için kullanılır.',
      },
      {
        'title': '2. Joker karakterler',
        'description': '% sıfır veya daha fazla karakteri, _ ise tek bir karakteri temsil eder.',
      },
      {
        'title': '3. Örnek',
        'description': "SELECT * FROM Ogrenciler WHERE Ad LIKE N'A%'; komutu A harfiyle başlayan adları bulur.",
      },
    ],
    'IN ve BETWEEN Operatörleri': [
      {
        'title': '1. IN operatörü',
        'description': 'IN, bir sütunun birden fazla belirtilen değerden biri olup olmadığını kontrol eder.',
      },
      {
        'title': '2. BETWEEN operatörü',
        'description': 'BETWEEN, belirli iki değer arasındaki kayıtları seçer. Sınır değerleri de kapsar.',
      },
      {
        'title': '3. Örnekler',
        'description': "SELECT * FROM Ogrenciler WHERE Sehir IN (N'Ankara', N'İzmir'); WHERE Yas BETWEEN 18 AND 25;",
      },
    ],
    'COUNT, SUM ve AVG Fonksiyonları': [
      {
        'title': '1. COUNT',
        'description': 'COUNT, belirtilen kayıtların sayısını hesaplar.',
      },
      {
        'title': '2. SUM ve AVG',
        'description': 'SUM sayısal değerleri toplar. AVG ise sayısal değerlerin ortalamasını hesaplar.',
      },
      {
        'title': '3. Örnekler',
        'description': 'SELECT COUNT(*) FROM Ogrenciler; kayıt sayısını bulur. SELECT AVG(Not) FROM Ogrenciler; not ortalamasını hesaplar.',
      },
    ],
    'MIN ve MAX Fonksiyonları': [
      {
        'title': '1. MIN fonksiyonu',
        'description': 'MIN, bir sütundaki en küçük değeri bulur.',
      },
      {
        'title': '2. MAX fonksiyonu',
        'description': 'MAX, bir sütundaki en büyük değeri bulur.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT MIN(Not), MAX(Not) FROM Ogrenciler; en düşük ve en yüksek notu getirir.',
      },
    ],
    'GROUP BY Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'GROUP BY, aynı değere sahip kayıtları gruplandırır.',
      },
      {
        'title': '2. Fonksiyonlarla kullanımı',
        'description': 'Genellikle COUNT, SUM ve AVG gibi toplama fonksiyonlarıyla birlikte kullanılır.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT Sehir, COUNT(*) FROM Ogrenciler GROUP BY Sehir; her şehirde kaç öğrenci olduğunu gösterir.',
      },
    ],
    'HAVING Komutu': [
      {
        'title': '1. Komutun amacı',
        'description': 'HAVING, GROUP BY ile oluşturulan gruplara koşul uygulamak için kullanılır.',
      },
      {
        'title': '2. WHERE ile farkı',
        'description': 'WHERE gruplandırma öncesinde kayıtları filtreler. HAVING ise gruplandırma sonrasında grupları filtreler.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT Sehir, COUNT(*) FROM Ogrenciler GROUP BY Sehir HAVING COUNT(*) > 2;',
      },
    ],
    'JOIN İşlemleri': [
      {
        'title': '1. JOIN nedir?',
        'description': 'JOIN, ortak veya ilişkili sütunlar üzerinden birden fazla tablodaki verileri birleştirir.',
      },
      {
        'title': '2. INNER JOIN',
        'description': 'INNER JOIN yalnızca iki tabloda eşleşen kayıtları getirir.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT * FROM Ogrenciler INNER JOIN Bolumler ON Ogrenciler.BolumId = Bolumler.Id;',
      },
    ],
    'Alt Sorgular (Subquery)': [
      {
        'title': '1. Alt sorgu nedir?',
        'description': 'Alt sorgu, başka bir SQL sorgusunun içerisinde çalışan sorgudur.',
      },
      {
        'title': '2. Nerede kullanılır?',
        'description': 'SELECT, WHERE ve FROM gibi bölümlerde kullanılabilir. Genellikle dış sorguya bilgi sağlamak için yazılır.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT * FROM Ogrenciler WHERE Not > (SELECT AVG(Not) FROM Ogrenciler);',
      },
    ],
    'İleri Seviye JOIN İşlemleri': [
      {
        'title': '1. LEFT JOIN',
        'description': 'Sol tablodaki bütün kayıtları, sağ tablodaki eşleşen kayıtlarla birlikte getirir. Eşleşme yoksa sağ taraftaki alanlar NULL olur.',
      },
      {
        'title': '2. RIGHT ve FULL JOIN',
        'description': 'RIGHT JOIN sağ tablodaki bütün kayıtları getirir. FULL JOIN ise her iki tablodaki eşleşen ve eşleşmeyen kayıtları getirir.',
      },
      {
        'title': '3. Örnek',
        'description': 'SELECT * FROM Ogrenciler LEFT JOIN Bolumler ON Ogrenciler.BolumId = Bolumler.Id;',
      },
    ],
    'VIEW Kullanımı': [
      {
        'title': '1. VIEW nedir?',
        'description': 'VIEW, bir sorgunun sonucunu sanal tablo gibi kullanmamızı sağlayan veritabanı nesnesidir.',
      },
      {
        'title': '2. Ne işe yarar?',
        'description': 'Sık kullanılan sorguları yeniden yazmadan kullanmayı ve belirli sütunları kullanıcıya göstermeyi kolaylaştırabilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'CREATE VIEW OgrenciListesi AS SELECT Id, Ad FROM Ogrenciler;',
      },
    ],
    'Stored Procedures': [
      {
        'title': '1. Stored Procedure nedir?',
        'description': 'Stored Procedure, veritabanında saklanan ve gerektiğinde çalıştırılabilen SQL komutları bütünüdür.',
      },
      {
        'title': '2. Ne işe yarar?',
        'description': 'Tekrar kullanılan işlemleri düzenli hale getirir. Parametre alarak farklı değerlerle çalışabilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'CREATE PROCEDURE TumOgrenciler AS SELECT * FROM Ogrenciler; komutu bir prosedür oluşturur.',
      },
    ],
    'Transaction İşlemleri': [
      {
        'title': '1. Transaction nedir?',
        'description': 'Transaction, bir veya birden fazla veritabanı işlemini tek bir işlem grubu olarak yönetir.',
      },
      {
        'title': '2. COMMIT ve ROLLBACK',
        'description': 'COMMIT işlemleri kalıcı hale getirir. ROLLBACK ise henüz onaylanmamış işlemleri geri alır.',
      },
      {
        'title': '3. Örnek',
        'description': 'BEGIN TRANSACTION; UPDATE Ogrenciler SET Not = 90 WHERE Id = 1; COMMIT;',
      },
    ],
    'Index Kavramı': [
      {
        'title': '1. Index nedir?',
        'description': 'Index, tablodaki verilere daha hızlı erişmeye yardımcı olan veritabanı yapısıdır.',
      },
      {
        'title': '2. Ne işe yarar?',
        'description': 'Uygun sütunlarda sorgu performansını artırabilir. Ancak gereksiz index kullanımı ek depolama ve güncelleme maliyeti oluşturabilir.',
      },
      {
        'title': '3. Örnek',
        'description': 'CREATE INDEX IX_Ogrenciler_Ad ON Ogrenciler(Ad); komutu Ad sütunu için index oluşturur.',
      },
    ],
    'Öğrenci Otomasyonu Projesi': [
      {
        'title': '1. Projenin amacı',
        'description': 'Öğrenci otomasyonu; öğrencileri, bölümleri ve notları veritabanında düzenli şekilde yönetmek için hazırlanır.',
      },
      {
        'title': '2. Tablolarımız',
        'description': 'Öğrenciler, Bölümler ve Notlar gibi tablolar oluşturabiliriz. Tablolar arasında ilişkiler kurabiliriz.',
      },
      {
        'title': '3. Kullanacağımız komutlar',
        'description': 'CREATE TABLE, INSERT, SELECT, UPDATE, DELETE ve JOIN komutlarını bir arada kullanarak öğrenci kayıtlarını yönetebiliriz.',
      },
    ],
  };

  return contents[lessonTitle] ??
      [
        {
          'title': '1. Konunun amacı',
          'description': '$lessonTitle konusunun temel kullanım amacını öğreneceksin.',
        },
        {
          'title': '2. Nasıl kullanılır?',
          'description': 'Bu konu SQL sorgularında belirli işlemleri gerçekleştirmek için kullanılır.',
        },
        {
          'title': '3. Küçük bir örnek',
          'description': 'SELECT * FROM Ogrenciler;',
        },
      ];
}

String get lessonExample {
  final examples = <String, String>{
    'Veritabanı Nedir?':
    'SELECT DB_NAME() AS VeritabaniAdi;',

    'Tablo, Satır ve Sütun Kavramları':
    'SELECT * FROM Ogrenciler;',

    'SQL Nedir?':
    'SELECT Ad, Soyad FROM Ogrenciler;',

    'SQL Server Nedir?':
    'SELECT @@VERSION;',

    'SQL Server Management Studio (SSMS)':
    'SELECT name FROM sys.databases;',

    'İlk Veritabanımızı Oluşturalım':
    'CREATE DATABASE OkulDB;\nGO\nUSE OkulDB;',

    'CREATE DATABASE Komutu':
    'CREATE DATABASE OkulDB;\nGO',

    'CREATE TABLE Komutu':
    'CREATE TABLE Ogrenciler (\n'
        '  Id INT PRIMARY KEY,\n'
        '  Ad NVARCHAR(50),\n'
        '  Yas INT\n'
        ');',

    'Veri Türleri':
    'CREATE TABLE Ogrenciler (\n'
        '  Id INT,\n'
        '  Ad NVARCHAR(50),\n'
        '  NotOrtalamasi DECIMAL(4,2),\n'
        '  DogumTarihi DATE\n'
        ');',

    'INSERT INTO Komutu':
    "INSERT INTO Ogrenciler (Id, Ad, Yas)\n"
        "VALUES (1, N'Ayşe', 20);",

    'SELECT Komutu':
    'SELECT * FROM Ogrenciler;',

    'WHERE Komutu':
    'SELECT * FROM Ogrenciler\n'
        'WHERE Yas > 18;',

    'ORDER BY Komutu':
    'SELECT * FROM Ogrenciler\n'
        'ORDER BY Ad ASC;',

    'DISTINCT Komutu':
    'SELECT DISTINCT Sehir\n'
        'FROM Ogrenciler;',

    'UPDATE Komutu':
    "UPDATE Ogrenciler\n"
        "SET Ad = N'Zeynep'\n"
        "WHERE Id = 1;",

    'DELETE Komutu':
    'DELETE FROM Ogrenciler\n'
        'WHERE Id = 1;',

    'LIKE Operatörü':
    "SELECT * FROM Ogrenciler\n"
        "WHERE Ad LIKE N'A%';",

    'IN ve BETWEEN Operatörleri':
    "SELECT * FROM Ogrenciler\n"
        "WHERE Sehir IN (N'Ankara', N'İzmir');\n\n"
        'SELECT * FROM Ogrenciler\n'
        'WHERE Yas BETWEEN 18 AND 25;',

    'COUNT, SUM ve AVG Fonksiyonları':
    'SELECT COUNT(*) AS OgrenciSayisi,\n'
        'SUM(Not) AS NotToplami,\n'
        'AVG(Not) AS NotOrtalamasi\n'
        'FROM Ogrenciler;',

    'MIN ve MAX Fonksiyonları':
    'SELECT MIN(Not) AS EnDusukNot,\n'
        'MAX(Not) AS EnYuksekNot\n'
        'FROM Ogrenciler;',

    'GROUP BY Komutu':
    'SELECT Sehir, COUNT(*) AS OgrenciSayisi\n'
        'FROM Ogrenciler\n'
        'GROUP BY Sehir;',

    'HAVING Komutu':
    'SELECT Sehir, COUNT(*) AS OgrenciSayisi\n'
        'FROM Ogrenciler\n'
        'GROUP BY Sehir\n'
        'HAVING COUNT(*) > 2;',

    'JOIN İşlemleri':
    'SELECT Ogrenciler.Ad, Bolumler.BolumAdi\n'
        'FROM Ogrenciler\n'
        'INNER JOIN Bolumler\n'
        'ON Ogrenciler.BolumId = Bolumler.Id;',

    'Alt Sorgular (Subquery)':
    'SELECT * FROM Ogrenciler\n'
        'WHERE Not > (\n'
        '  SELECT AVG(Not) FROM Ogrenciler\n'
        ');',

    'İleri Seviye JOIN İşlemleri':
    'SELECT * FROM Ogrenciler\n'
        'LEFT JOIN Bolumler\n'
        'ON Ogrenciler.BolumId = Bolumler.Id;',

    'VIEW Kullanımı':
    'CREATE VIEW OgrenciListesi AS\n'
        'SELECT Id, Ad FROM Ogrenciler;\n'
        'GO\n'
        'SELECT * FROM OgrenciListesi;',

    'Stored Procedures':
    'CREATE PROCEDURE TumOgrenciler\n'
        'AS\n'
        'BEGIN\n'
        '  SELECT * FROM Ogrenciler;\n'
        'END;\n'
        'GO\n'
        'EXEC TumOgrenciler;',

    'Transaction İşlemleri':
    'BEGIN TRANSACTION;\n'
        'UPDATE Ogrenciler\n'
        'SET Not = 90\n'
        'WHERE Id = 1;\n'
        'COMMIT TRANSACTION;',

    'Index Kavramı':
    'CREATE INDEX IX_Ogrenciler_Ad\n'
        'ON Ogrenciler(Ad);',

    'Öğrenci Otomasyonu Projesi':
    'CREATE DATABASE OgrenciOtomasyonu;\n'
        'GO\n'
        'USE OgrenciOtomasyonu;\n'
        'GO\n'
        'CREATE TABLE Ogrenciler (\n'
        '  Id INT PRIMARY KEY,\n'
        '  Ad NVARCHAR(50),\n'
        '  Soyad NVARCHAR(50)\n'
        ');',
  };

  return examples[lessonTitle] ?? 'SELECT * FROM Ogrenciler;';
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: darkColor,
appBar: AppBar(
backgroundColor: darkColor,
foregroundColor: Colors.white,
title: Text('Ders $lessonNumber'),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(22),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
lessonTitle,
style: const TextStyle(
color: Colors.white,
fontSize: 26,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 20),

  _lessonSection(
    'Bu derste ne öğreneceksin?',
    lessonDescription,
  ),

  ...lessonContent.map(
        (content) => _lessonSection(
      content['title']!,
      content['description']!,
    ),
  ),

  const SizedBox(height: 10),

  const Text(
    'SQL Kod Örneği',
    style: TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  ),

  const SizedBox(height: 12),

  Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    margin: const EdgeInsets.only(bottom: 20),
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: primaryColor.withValues(alpha: 0.4),
      ),
    ),
    child: SelectableText(
      lessonExample,
      style: const TextStyle(
        color: Color(0xFF8DDBBD),
        fontSize: 14,
        height: 1.7,
        fontFamily: 'monospace',
      ),
    ),
  ),

  const SizedBox(height: 10),

  const SizedBox(height: 15),

  const Text(
    'Öğrendiklerini Pekiştir',
    style: TextStyle(
      color: Colors.white,
      fontSize: 23,
      fontWeight: FontWeight.bold,
    ),
  ),

  const SizedBox(height: 8),

  const Text(
    'Bir etkinlik seç ve öğrendiklerini uygula.',
    style: TextStyle(
      color: Colors.white70,
      fontSize: 14,
    ),
  ),

  const SizedBox(height: 18),

  SqlActivityMenu(lessonTitle: lessonTitle),

  const SizedBox(height: 25),
],
),
),
);
}

Widget _lessonSection(String title, String description) {
return Card(
color: Colors.white.withValues(alpha: 0.08),
margin: const EdgeInsets.only(bottom: 16),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(16),
),
child: Padding(
padding: const EdgeInsets.all(18),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
title,
style: const TextStyle(
color: Color(0xFFB5A8FF),
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 10),
Text(
description,
style: const TextStyle(
color: Colors.white70,
fontSize: 15,
height: 1.6,
),
),
],
),
),
);
}

Widget _quizCard(BuildContext context) {
return Card(
color: Colors.white.withValues(alpha: 0.08),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(16),
),
child: Padding(
padding: const EdgeInsets.all(18),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
'Veritabanının temel amacı aşağıdakilerden hangisidir?',
style: TextStyle(
color: Colors.white,
fontSize: 16,
fontWeight: FontWeight.w600,
),
),
const SizedBox(height: 15),
...[
'Bilgisayarı hızlandırmak',
'Bilgileri düzenli saklamak ve yönetmek',
'Ekran parlaklığını artırmak',
'İnternet bağlantısı sağlamak',
].map(
(answer) => Padding(
padding: const EdgeInsets.only(bottom: 9),
child: OutlinedButton(
style: OutlinedButton.styleFrom(
foregroundColor: Colors.white,
minimumSize: const Size(double.infinity, 45),
alignment: Alignment.centerLeft,
side: BorderSide(
color: Colors.white.withValues(alpha: 0.2),
),
),
onPressed: () {
final isCorrect = answer ==
'Bilgileri düzenli saklamak ve yönetmek';

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
isCorrect
? 'Doğru cevap! Tebrikler.'
: 'Tekrar dene. Veritabanının ne işe yaradığını düşün.',
),
),
);
},
child: Text(answer),
),
),
),
],
),
),
);
}
}


class SqlQuizCard extends StatefulWidget {
  final String lessonTitle;

  const SqlQuizCard({
    super.key,
    required this.lessonTitle,
  });

  @override
  State<SqlQuizCard> createState() => _SqlQuizCardState();
}

class _SqlQuizCardState extends State<SqlQuizCard> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;

  int bestScore = 0;
  int lastScore = 0;

  bool isLoading = true;
  bool resultSaved = false;

  List<Map<String, dynamic>> get questions {
    return SqlLessonActivityInfo.getQuestions(widget.lessonTitle);
  }

  String get bestScoreKey =>
      'sql_quiz_best_${widget.lessonTitle}';

  String get lastScoreKey =>
      'sql_quiz_last_${widget.lessonTitle}';

  @override
  void initState() {
    super.initState();
    loadQuizProgress();
  }

  Future<void> loadQuizProgress() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      bestScore = prefs.getInt(bestScoreKey) ?? 0;
      lastScore = prefs.getInt(lastScoreKey) ?? 0;
      isLoading = false;
    });
  }

  Future<void> saveQuizResult() async {
    final prefs = await SharedPreferences.getInstance();

    final percentage = questions.isEmpty
        ? 0
        : (score / questions.length * 100).round();

    await prefs.setInt(lastScoreKey, percentage);

    if (percentage > bestScore) {
      await prefs.setInt(bestScoreKey, percentage);
    }

    if (!mounted) return;

    setState(() {
      lastScore = percentage;

      if (percentage > bestScore) {
        bestScore = percentage;
      }

      resultSaved = true;
    });
  }

  void selectAnswer(int index) {
    if (selectedAnswer != null) return;

    setState(() {
      selectedAnswer = index;

      if (index == questions[currentQuestion]['answer']) {
        score++;
      }
    });
  }

  Future<void> nextQuestion() async {
    if (currentQuestion == questions.length - 1) {
      await saveQuizResult();
    }

    if (!mounted) return;

    setState(() {
      currentQuestion++;
      selectedAnswer = null;
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      resultSaved = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (questions.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Text('Bu ders için henüz soru eklenmemiş.'),
        ),
      );
    }

    if (currentQuestion >= questions.length) {
      return buildResult();
    }

    final question = questions[currentQuestion];
    final options = question['options'] as List<String>;
    final correctAnswer = question['answer'] as int;

    return Card(
      color: Colors.white.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Bilgini Test Et',
                  style: TextStyle(
                    color: Color(0xFFB5A8FF),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Soru ${currentQuestion + 1}/${questions.length}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.lessonTitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (currentQuestion + 1) / questions.length,
                minHeight: 7,
                backgroundColor: Colors.white12,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              question['question'] as String,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(options.length, (index) {
              final isSelected = selectedAnswer == index;
              final isCorrect = index == correctAnswer;

              Color borderColor = Colors.white24;
              Color backgroundColor = Colors.transparent;

              if (selectedAnswer != null && isCorrect) {
                borderColor = Colors.greenAccent;
                backgroundColor =
                    Colors.green.withValues(alpha: 0.12);
              } else if (isSelected && !isCorrect) {
                borderColor = Colors.redAccent;
                backgroundColor =
                    Colors.red.withValues(alpha: 0.12);
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: selectedAnswer == null
                        ? () => selectAnswer(index)
                        : null,
                    style: OutlinedButton.styleFrom(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.all(14),
                      backgroundColor: backgroundColor,
                      side: BorderSide(color: borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      options[index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              );
            }),
            if (selectedAnswer != null) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: selectedAnswer == correctAnswer
                      ? Colors.green.withValues(alpha: 0.13)
                      : Colors.red.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedAnswer == correctAnswer
                          ? 'Doğru cevap!'
                          : 'Bu cevap doğru değil.',
                      style: TextStyle(
                        color: selectedAnswer == correctAnswer
                            ? Colors.greenAccent
                            : Colors.redAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      question['explanation'] as String,
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(14),
                  ),
                  child: Text(
                    currentQuestion == questions.length - 1
                        ? 'Sonuçları Gör'
                        : 'Sonraki Soru',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildResult() {
    final percentage =
    (score / questions.length * 100).round();

    return Card(
      color: Colors.white.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const Icon(
              Icons.emoji_events_rounded,
              color: Color(0xFFFFC857),
              size: 55,
            ),
            const SizedBox(height: 15),
            const Text(
              'Test Tamamlandı!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              '%$percentage',
              style: const TextStyle(
                color: Color(0xFFB5A8FF),
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$score / ${questions.length} doğru cevap',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'En yüksek puanın: %$bestScore',
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Son puanın: %$lastScore',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: restartQuiz,
                icon: const Icon(Icons.refresh),
                label: const Text('Testi Yeniden Çöz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class SqlPracticeCard extends StatefulWidget {
  final String lessonTitle;

  const SqlPracticeCard({
    super.key,
    required this.lessonTitle,
  });

  @override
  State<SqlPracticeCard> createState() =>
      _SqlPracticeCardState();
}

class _SqlPracticeCardState extends State<SqlPracticeCard> {
  late List<bool> completed;
  bool isLoading = true;

  String get storageKey => 'sql_tasks_${widget.lessonTitle}';

  @override
  void initState() {
    super.initState();
    completed = List<bool>.filled(5, false);
    loadTasks();
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTasks = prefs.getStringList(storageKey);

    if (!mounted) return;

    setState(() {
      if (savedTasks != null && savedTasks.length == 5) {
        completed = savedTasks.map((item) => item == 'true').toList();
      }
      isLoading = false;
    });
  }

  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      storageKey,
      completed.map((item) => item.toString()).toList(),
    );
  }

  Future<void> updateTask(int index, bool value) async {
    setState(() {
      completed[index] = value;
    });

    await saveTasks();
  }

  Future<void> resetTasks() async {
    setState(() {
      completed = List<bool>.filled(5, false);
    });

    await saveTasks();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = SqlLessonActivityInfo.getTasks(widget.lessonTitle);

    final completedCount =
        completed.where((item) => item).length;

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Card(
      color: Colors.white.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.edit_note_rounded,
                  color: Color(0xFFB5A8FF),
                  size: 25,
                ),
                SizedBox(width: 8),
                Text(
                  'Mini Görevler',
                  style: TextStyle(
                    color: Color(0xFFB5A8FF),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              widget.lessonTitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              '$completedCount / ${tasks.length} görev tamamlandı',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: tasks.isEmpty ? 0 : completedCount / tasks.length,
                minHeight: 8,
                backgroundColor: Colors.white12,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 15),
            ...List.generate(tasks.length, (index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white24,
                  ),
                ),
                child: CheckboxListTile(
                  value: index < completed.length
                      ? completed[index]
                      : false,
                  activeColor: primaryColor,
                  checkColor: Colors.white,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    'Görev ${index + 1}',
                    style: const TextStyle(
                      color: Color(0xFFB5A8FF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    tasks[index],
                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  onChanged: (value) {
                    updateTask(index, value ?? false);
                  },
                ),
              );
            }),
            if (completedCount == tasks.length && tasks.isNotEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  'Tebrikler! Bu dersin tüm görevlerini tamamladın.',
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: resetTasks,
                icon: const Icon(Icons.refresh),
                label: const Text('Görevleri Sıfırla'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SqlLessonActivityInfo {
  static Map<String, String> getInfo(String title) {
    final data = <String, Map<String, String>>{
      'Veritabanı Nedir?': {
        'purpose': 'Verileri düzenli biçimde saklamak, bulmak ve yönetmek.',
        'command': 'Veritabanı',
        'example': 'OkulDB veritabanında öğrenci bilgileri saklanabilir.',
        'rule': 'Veritabanı, birbiriyle ilişkili verilerin düzenli tutulmasını sağlar.',
        'mistake': 'Veritabanını yalnızca resim ve dosya saklama aracı olarak düşünmek.',
      },
      'Tablo, Satır ve Sütun Kavramları': {
        'purpose': 'Verileri tablolar, satırlar ve sütunlar yardımıyla düzenlemek.',
        'command': 'Tablo, satır ve sütun',
        'example': 'Ogrenciler tablosunda Ad, Soyad ve Yas sütunları bulunabilir.',
        'rule': 'Sütun alanı, satır ise bir kaydı temsil eder.',
        'mistake': 'Satır ve sütun kavramlarını birbirine karıştırmak.',
      },
      'SQL Nedir?': {
        'purpose': 'Veritabanlarında veri sorgulamak ve verileri yönetmek.',
        'command': 'SQL',
        'example': 'SELECT * FROM Ogrenciler;',
        'rule': 'SQL, ilişkisel veritabanlarıyla çalışmak için kullanılan bir dildir.',
        'mistake': 'SQL komutlarını programlama dilinden bağımsız olarak düşünmemek.',
      },
      'SQL Server Nedir?': {
        'purpose': 'Veritabanlarını oluşturmak, saklamak ve yönetmek.',
        'command': 'SQL Server',
        'example': 'SQL Server üzerinde OkulDB veritabanı oluşturulabilir.',
        'rule': 'SQL Server bir veritabanı yönetim sistemidir.',
        'mistake': 'SQL Server ile SQL dilini aynı şey sanmak.',
      },
      'SQL Server Management Studio (SSMS)': {
        'purpose': 'SQL Server veritabanlarını grafik arayüz üzerinden yönetmek.',
        'command': 'SSMS',
        'example': 'SSMS üzerinden yeni sorgu penceresi açıp SQL komutu çalıştırılabilir.',
        'rule': 'SSMS, SQL Server ile çalışmayı kolaylaştıran yönetim aracıdır.',
        'mistake': 'SSMS ile SQL Server ürününü aynı şey sanmak.',
      },
      'İlk Veritabanımızı Oluşturalım': {
        'purpose': 'İlk veritabanını oluşturup SQL Server üzerinde kullanmak.',
        'command': 'CREATE DATABASE',
        'example': 'CREATE DATABASE OkulDB;',
        'rule': 'Veritabanı oluştururken benzersiz ve anlaşılır bir ad seçilmelidir.',
        'mistake': 'Oluşturulacak veritabanının adını yazmayı unutmak.',
      },
      'CREATE DATABASE Komutu': {
        'purpose': 'Yeni bir veritabanı oluşturmak.',
        'command': 'CREATE DATABASE',
        'example': 'CREATE DATABASE KutuphaneDB;',
        'rule': 'CREATE DATABASE komutundan sonra veritabanının adı yazılır.',
        'mistake': 'Komut ile veritabanı adı arasındaki boşluğu veya adı unutmak.',
      },
      'CREATE TABLE Komutu': {
        'purpose': 'Veritabanı içerisinde yeni bir tablo oluşturmak.',
        'command': 'CREATE TABLE',
        'example': 'CREATE TABLE Ogrenciler (Id INT, Ad VARCHAR(50));',
        'rule': 'Tablo oluştururken sütun adları ve veri türleri belirtilir.',
        'mistake': 'Sütunların veri türlerini belirtmemek.',
      },
      'Veri Türleri': {
        'purpose': 'Tablolardaki verilerin hangi türde saklanacağını belirlemek.',
        'command': 'INT, VARCHAR, DATE',
        'example': 'Ad VARCHAR(50), Yas INT, DogumTarihi DATE',
        'rule': 'INT tam sayılar, VARCHAR metinler, DATE tarihler için kullanılabilir.',
        'mistake': 'Metin içeren bir alana uygun olmayan sayısal veri türü vermek.',
      },
      'INSERT INTO Komutu': {
        'purpose': 'Tabloya yeni kayıt eklemek.',
        'command': 'INSERT INTO',
        'example': "INSERT INTO Ogrenciler (Ad) VALUES ('Ayşe');",
        'rule': 'VALUES bölümüne eklenecek değerler yazılır.',
        'mistake': 'Metin değerlerini tek tırnak içine almamak.',
      },
      'SELECT Komutu': {
        'purpose': 'Tablodaki verileri görüntülemek ve sorgulamak.',
        'command': 'SELECT',
        'example': 'SELECT Ad FROM Ogrenciler;',
        'rule': 'SELECT sonrasında görüntülenmek istenen sütunlar yazılır.',
        'mistake': 'Görüntülenmek istenen sütun adını yanlış yazmak.',
      },
      'WHERE Komutu': {
        'purpose': 'Belirli koşulları sağlayan kayıtları seçmek.',
        'command': 'WHERE',
        'example': 'SELECT * FROM Ogrenciler WHERE Yas > 18;',
        'rule': 'WHERE, sorguya koşul eklemek için kullanılır.',
        'mistake': 'Koşul yazarken karşılaştırma operatörünü yanlış kullanmak.',
      },
      'ORDER BY Komutu': {
        'purpose': 'Sorgu sonuçlarını belirli bir sütuna göre sıralamak.',
        'command': 'ORDER BY',
        'example': 'SELECT * FROM Ogrenciler ORDER BY Ad ASC;',
        'rule': 'ASC artan, DESC azalan sıralama yapar.',
        'mistake': 'Artan ve azalan sıralama ifadelerini karıştırmak.',
      },
      'DISTINCT Komutu': {
        'purpose': 'Sorgu sonuçlarındaki tekrar eden değerleri tekilleştirmek.',
        'command': 'DISTINCT',
        'example': 'SELECT DISTINCT Sehir FROM Ogrenciler;',
        'rule': 'DISTINCT tekrar eden sonuçları kaldırır.',
        'mistake': 'DISTINCT komutunun tablodaki kayıtları sildiğini düşünmek.',
      },
      'UPDATE Komutu': {
        'purpose': 'Tabloda bulunan kayıtları güncellemek.',
        'command': 'UPDATE',
        'example': "UPDATE Ogrenciler SET Ad = 'Mehmet' WHERE Id = 1;",
        'rule': 'UPDATE ile SET birlikte kullanılır; WHERE hangi kayıtların değişeceğini belirler.',
        'mistake': 'WHERE kullanmadan tüm kayıtları değiştirebileceğini unutmak.',
      },
      'DELETE Komutu': {
        'purpose': 'Tablodan belirli kayıtları silmek.',
        'command': 'DELETE',
        'example': 'DELETE FROM Ogrenciler WHERE Id = 1;',
        'rule': 'WHERE koşulu silinecek kayıtları sınırlar.',
        'mistake': 'WHERE kullanmadan tüm tablonun kayıtlarını silebileceğini unutmak.',
      },
      'LIKE Operatörü': {
        'purpose': 'Metinlerde belirli bir desene uyan kayıtları bulmak.',
        'command': 'LIKE',
        'example': "SELECT * FROM Ogrenciler WHERE Ad LIKE 'A%';",
        'rule': '% sıfır veya daha fazla karakteri temsil eder.',
        'mistake': 'LIKE ile kullanılan joker karakterlerin anlamlarını karıştırmak.',
      },
      'IN ve BETWEEN Operatörleri': {
        'purpose': 'Birden fazla değeri veya belirli bir aralığı kontrol etmek.',
        'command': 'IN ve BETWEEN',
        'example': 'SELECT * FROM Ogrenciler WHERE Yas BETWEEN 18 AND 25;',
        'rule': 'IN listedeki değerleri, BETWEEN ise aralıktaki değerleri kontrol eder.',
        'mistake': 'BETWEEN kullanırken başlangıç ve bitiş değerlerini karıştırmak.',
      },
      'COUNT, SUM ve AVG Fonksiyonları': {
        'purpose': 'Kayıt sayısını bulmak, toplam ve ortalama hesaplamak.',
        'command': 'COUNT, SUM ve AVG',
        'example': 'SELECT AVG(Notu) FROM Ogrenciler;',
        'rule': 'COUNT sayar, SUM toplar, AVG ortalama hesaplar.',
        'mistake': 'COUNT, SUM ve AVG fonksiyonlarının görevlerini karıştırmak.',
      },
      'MIN ve MAX Fonksiyonları': {
        'purpose': 'Bir sütundaki en küçük ve en büyük değeri bulmak.',
        'command': 'MIN ve MAX',
        'example': 'SELECT MAX(Notu) FROM Ogrenciler;',
        'rule': 'MIN en küçük, MAX en büyük değeri döndürür.',
        'mistake': 'MIN ve MAX fonksiyonlarını ters kullanmak.',
      },
      'GROUP BY Komutu': {
        'purpose': 'Kayıtları ortak özelliklerine göre gruplandırmak.',
        'command': 'GROUP BY',
        'example': 'SELECT Sehir, COUNT(*) FROM Ogrenciler GROUP BY Sehir;',
        'rule': 'GROUP BY aynı değerlere sahip kayıtları gruplar.',
        'mistake': 'Gruplandırma yapılması gereken sütunu GROUP BY bölümüne eklememek.',
      },
      'HAVING Komutu': {
        'purpose': 'Gruplandırılmış sonuçlara koşul uygulamak.',
        'command': 'HAVING',
        'example': 'SELECT Sehir, COUNT(*) FROM Ogrenciler GROUP BY Sehir HAVING COUNT(*) > 2;',
        'rule': 'HAVING gruplara koşul uygular; WHERE satırları filtreler.',
        'mistake': 'HAVING ile WHERE komutlarının görevlerini karıştırmak.',
      },
      'JOIN İşlemleri': {
        'purpose': 'İlişkili tablolardaki verileri birleştirmek.',
        'command': 'JOIN',
        'example': 'SELECT * FROM Ogrenciler INNER JOIN Bolumler ON Ogrenciler.BolumId = Bolumler.Id;',
        'rule': 'JOIN işlemlerinde tablolar arasındaki ilişki ON ile belirtilir.',
        'mistake': 'İlişkili sütunları ON bölümünde belirtmemek.',
      },
      'Alt Sorgular (Subquery)': {
        'purpose': 'Bir sorgunun sonucunu başka bir sorguda kullanmak.',
        'command': 'Subquery',
        'example': 'SELECT * FROM Ogrenciler WHERE Notu > (SELECT AVG(Notu) FROM Ogrenciler);',
        'rule': 'Alt sorgu başka bir sorgunun içerisinde yer alır.',
        'mistake': 'Alt sorgunun döndürdüğü değer türünü ana sorguyla uyumsuz kullanmak.',
      },
      'İleri Seviye JOIN İşlemleri': {
        'purpose': 'Farklı JOIN türleriyle ilişkili tabloları farklı şekillerde birleştirmek.',
        'command': 'INNER JOIN, LEFT JOIN, RIGHT JOIN',
        'example': 'SELECT * FROM Ogrenciler LEFT JOIN Bolumler ON Ogrenciler.BolumId = Bolumler.Id;',
        'rule': 'LEFT JOIN sol tablodaki tüm kayıtları korur.',
        'mistake': 'INNER JOIN ve LEFT JOIN sonuçlarının her zaman aynı olduğunu düşünmek.',
      },
      'VIEW Kullanımı': {
        'purpose': 'Sorguları sanal tablo görünümü olarak saklamak.',
        'command': 'CREATE VIEW',
        'example': 'CREATE VIEW OgrenciListesi AS SELECT Ad FROM Ogrenciler;',
        'rule': 'VIEW, bir sorgu üzerinden sanal görünüm oluşturur.',
        'mistake': 'VIEW oluşturmanın her durumda yeni ve bağımsız bir tablo oluşturduğunu düşünmek.',
      },
      'Stored Procedures': {
        'purpose': 'SQL komutlarını saklayıp gerektiğinde tekrar çalıştırmak.',
        'command': 'CREATE PROCEDURE',
        'example': 'CREATE PROCEDURE OgrencileriGetir AS SELECT * FROM Ogrenciler;',
        'rule': 'Stored Procedure EXEC komutuyla çalıştırılabilir.',
        'mistake': 'Stored Procedure oluşturmak ile çalıştırmayı aynı işlem sanmak.',
      },
      'Transaction İşlemleri': {
        'purpose': 'Birden fazla veritabanı işlemini tek bir işlem grubu olarak yönetmek.',
        'command': 'BEGIN TRANSACTION, COMMIT, ROLLBACK',
        'example': 'BEGIN TRANSACTION; UPDATE Ogrenciler SET Notu = 90 WHERE Id = 1; COMMIT;',
        'rule': 'COMMIT değişiklikleri onaylar, ROLLBACK geri alır.',
        'mistake': 'İşlem tamamlanmadan COMMIT ve ROLLBACK farkını göz ardı etmek.',
      },
      'Index Kavramı': {
        'purpose': 'Veritabanında belirli kayıtlara erişimi hızlandırmaya yardımcı olmak.',
        'command': 'CREATE INDEX',
        'example': 'CREATE INDEX IX_OgrenciAd ON Ogrenciler(Ad);',
        'rule': 'Index sorgu performansını artırabilir ancak ek depolama ve bakım maliyeti oluşturur.',
        'mistake': 'Her sütuna gereksiz yere index eklemek.',
      },
      'Öğrenci Otomasyonu Projesi': {
        'purpose': 'Öğrenci, bölüm ve not bilgilerini bir arada yöneten bir veritabanı tasarlamak.',
        'command': 'CREATE TABLE, INSERT, SELECT, JOIN',
        'example': 'Ogrenciler ve Bolumler tablolarını BolumId alanıyla ilişkilendirmek.',
        'rule': 'Tablolar, birincil ve yabancı anahtarlarla ilişkilendirilebilir.',
        'mistake': 'Tablolar arasındaki ilişkileri ve veri bütünlüğünü planlamadan projeye başlamak.',
      },
    };

    return data[title] ?? {
      'purpose': '$title konusunu öğrenmek ve SQL Server üzerinde kullanmak.',
      'command': title,
      'example': 'SELECT * FROM Ogrenciler;',
      'rule': 'Komutun kullanım amacını ve doğru söz dizimini öğren.',
      'mistake': 'Komutun kullanım amacını bilmeden uygulamak.',
    };
  }

  static List<String> getTasks(String title) {
    final info = getInfo(title);

    return [
      '${info['purpose']} cümlesini kendi kelimelerinle açıkla.',
      '${info['command']} ifadesinin ne işe yaradığını araştır ve not al.',
      'Şu örneği incele: ${info['example']}',
      'Örneği kendi oluşturduğun bir tablo veya veritabanı adına göre uyarlamayı dene.',
      'Şu önemli noktayı kontrol et: ${info['rule']}',
    ];
  }

  static List<Map<String, dynamic>> getQuestions(String title) {
    final info = getInfo(title);

    return [
      {
        'question': '$title konusunun temel amacı nedir?',
        'options': [
          info['purpose']!,
          'Bilgisayarın ekran parlaklığını değiştirmek.',
          'İnternet bağlantısını yönetmek.',
          'Dosyaların görünümünü değiştirmek.',
        ],
        'answer': 0,
        'explanation': info['purpose']!,
      },
      {
        'question': 'Bu konuda kullanılan temel ifade veya komut hangisidir?',
        'options': [
          'PRINT',
          info['command']!,
          'PAUSE',
          'DRAW',
        ],
        'answer': 1,
        'explanation': 'Bu dersin temel ifadesi: ${info['command']}',
      },
      {
        'question': 'Aşağıdakilerden hangisi bu konuya ait doğru bir örnektir?',
        'options': [
          'Bilgisayarı yeniden başlatmak.',
          'Ekran rengini değiştirmek.',
          info['example']!,
          'Klavye sesini açmak.',
        ],
        'answer': 2,
        'explanation': info['example']!,
      },
      {
        'question': 'Bu konuda bilinmesi gereken önemli kural hangisidir?',
        'options': [
          'Her SQL komutu mutlaka tablo silmelidir.',
          'Veritabanında hiçbir kural bulunmaz.',
          'Bütün sütunlar aynı veri türünde olmalıdır.',
          info['rule']!,
        ],
        'answer': 3,
        'explanation': info['rule']!,
      },
      {
        'question': 'Bu konuyu öğrenirken hangi hatadan kaçınmalısın?',
        'options': [
          info['mistake']!,
          'Komutların ne işe yaradığını öğrenmek.',
          'Örnekleri dikkatlice incelemek.',
          'Sorguları kontrollü şekilde denemek.',
        ],
        'answer': 0,
        'explanation': 'Dikkat etmen gereken hata: ${info['mistake']}',
      },
    ];
  }
}

// ETKİNLİK SEÇİM ALANI


class SqlActivityMenu extends StatelessWidget {
  final String lessonTitle;

  const SqlActivityMenu({
    super.key,
    required this.lessonTitle,
  });

  void _openActivity(
      BuildContext context,
      String title,
      Widget content,
      ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SqlActivityScreen(
          title: title,
          content: content,
        ),
      ),
    );
  }

  Widget _activityCard(
      BuildContext context,
      String title,
      String description,
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: color.withValues(alpha: 0.35),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 13),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              description,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.15,
          children: [
            _activityCard(
              context,
              'Mini Görevler',
              '5 görevle öğrendiklerini pekiştir.',
              Icons.extension_rounded,
              const Color(0xFFB5A8FF),
                  () {
                _openActivity(
                  context,
                  'Mini Görevler',
                  SqlPracticeCard(lessonTitle: lessonTitle),
                );
              },
            ),
            _activityCard(
              context,
              'Kod Pratiği',
              'SQL komutlarını yazmayı dene.',
              Icons.code_rounded,
              const Color(0xFF67DCC5),
                  () {
                _openActivity(
                  context,
                  'Kod Pratiği',
                  SqlCodePracticeCard(lessonTitle: lessonTitle),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        _activityCard(
          context,
          'Mini Sınav',
          '5 soruluk test ile bilgini ölç.',
          Icons.emoji_events_rounded,
          const Color(0xFFFFC857),
              () {
            _openActivity(
              context,
              'Mini Sınav',
              SqlQuizCard(lessonTitle: lessonTitle),
            );
          },
        ),
      ],
    );
  }
}

// ETKİNLİK EKRANI

class SqlActivityScreen extends StatelessWidget {
  final String title;
  final Widget content;

  const SqlActivityScreen({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkColor,
      appBar: AppBar(
        backgroundColor: darkColor,
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: content,
      ),
    );
  }
}

// SQL KOD PRATİĞİ


class SqlCodePracticeCard extends StatefulWidget {
  final String lessonTitle;

  const SqlCodePracticeCard({
    super.key,
    required this.lessonTitle,
  });

  @override
  State<SqlCodePracticeCard> createState() =>
      _SqlCodePracticeCardState();
}

class _SqlCodePracticeCardState
    extends State<SqlCodePracticeCard> {
  final TextEditingController _controller =
  TextEditingController();

  bool _showExample = false;
  bool? _isCorrect;

  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      if (_isCorrect != null) {
        setState(() {
          _isCorrect = null;
        });
      }
    });
  }

  Map<String, String> get practiceInfo {
    final title = widget.lessonTitle.toLowerCase();

    if (title.contains('veritabanı nedir')) {
      return {
        'title': 'İlk Veritabanını Oluştur!',
        'task': 'OkulDB adında bir veritabanı oluştur.',
        'code': 'CREATE DATABASE OkulDB;',
        'explanation': 'CREATE DATABASE yeni bir veritabanı oluşturur.',
      };
    } else if (title.contains('tablo') ||
        title.contains('satır') ||
        title.contains('sütun')) {
      return {
        'title': 'Öğrenci Tablosunu Oluştur!',
        'task': 'Ogrenciler tablosunda OgrenciID, Ad ve Yas sütunlarını oluştur.',
        'code': 'CREATE TABLE Ogrenciler (\n'
            'OgrenciID INT,\n'
            'Ad NVARCHAR(50),\n'
            'Yas INT\n'
            ');',
        'explanation': 'CREATE TABLE tablo oluşturur. INT sayılar, NVARCHAR metinler için kullanılır.',
      };
    } else if (title.contains('sql nedir')) {
      return {
        'title': 'İlk SQL Sorgunu Yaz!',
        'task': 'Ogrenciler tablosundaki bütün kayıtları listele.',
        'code': 'SELECT * FROM Ogrenciler;',
        'explanation': 'SQL, veritabanlarıyla iletişim kurmak için kullanılan sorgulama dilidir.',
      };
    } else if (title.contains('sql server nedir')) {
      return {
        'title': 'SQL Server Sorgusu Yaz!',
        'task': 'Ogrenciler tablosundaki bütün bilgileri getir.',
        'code': 'SELECT * FROM Ogrenciler;',
        'explanation': 'SQL Server, Microsoft tarafından geliştirilen ilişkisel veritabanı yönetim sistemidir.',
      };
    } else if (title.contains('ssms')) {
      return {
        'title': 'SSMS ile Sorgu Yaz!',
        'task': 'Ogrenciler tablosundan yalnızca Ad sütununu listele.',
        'code': 'SELECT Ad FROM Ogrenciler;',
        'explanation': 'SSMS, SQL Server veritabanlarını yönetmek ve sorgu çalıştırmak için kullanılan arayüzdür.',
      };
    } else if (title.contains('ilk veritabanımız')) {
      return {
        'title': 'İlk Veritabanını Oluştur!',
        'task': 'KutuphaneDB adında bir veritabanı oluştur.',
        'code': 'CREATE DATABASE KutuphaneDB;',
        'explanation': 'CREATE DATABASE komutu yeni bir veritabanı oluşturur.',
      };
    } else if (title.contains('create database')) {
      return {
        'title': 'CREATE DATABASE Kullan!',
        'task': 'OkulDB adında bir veritabanı oluştur.',
        'code': 'CREATE DATABASE OkulDB;',
        'explanation': 'CREATE DATABASE komutundan sonra veritabanının adı yazılır.',
      };
    } else if (title.contains('create table')) {
      return {
        'title': 'Yeni Tablo Oluştur!',
        'task': 'Dersler adında, DersID ve DersAdi sütunları bulunan bir tablo oluştur.',
        'code': 'CREATE TABLE Dersler (\n'
            'DersID INT,\n'
            'DersAdi NVARCHAR(50)\n'
            ');',
        'explanation': 'CREATE TABLE yeni bir tablo oluşturur. Sütunlar parantez içinde tanımlanır.',
      };
    } else if (title.contains('veri türleri')) {
      return {
        'title': 'Veri Türlerini Kullan!',
        'task': 'Ogrenciler tablosunda ID için INT, Ad için NVARCHAR(50) kullan.',
        'code': 'CREATE TABLE Ogrenciler (\n'
            'ID INT,\n'
            'Ad NVARCHAR(50)\n'
            ');',
        'explanation': 'INT tam sayı, NVARCHAR(50) metin verilerini saklar.',
      };
    } else if (title.contains('insert')) {
      return {
        'title': 'Tabloya Öğrenci Ekle!',
        'task': 'Ogrenciler tablosuna Ali Yılmaz kaydını ekle.',
        'code': "INSERT INTO Ogrenciler (Ad, Soyad)\n"
            "VALUES (N'Ali', N'Yılmaz');",
        'explanation': 'INSERT INTO tabloya yeni kayıt ekler. VALUES eklenecek değerleri belirtir.',
      };
    } else if (title.contains('select')) {
      return {
        'title': 'Verileri Listele!',
        'task': 'Ogrenciler tablosundan yalnızca Ad ve Soyad sütunlarını getir.',
        'code': 'SELECT Ad, Soyad FROM Ogrenciler;',
        'explanation': 'SELECT hangi sütunların getirileceğini, FROM ise tablonun adını belirtir.',
      };
    } else if (title.contains('where')) {
      return {
        'title': 'Koşula Göre Veri Bul!',
        'task': 'Yaşı 18 olan öğrencileri listele.',
        'code': 'SELECT * FROM Ogrenciler\nWHERE Yas = 18;',
        'explanation': 'WHERE belirli koşulları sağlayan kayıtları filtreler.',
      };
    } else if (title.contains('order by')) {
      return {
        'title': 'Verileri Sırala!',
        'task': 'Öğrencileri Ad sütununa göre A’dan Z’ye sırala.',
        'code': 'SELECT * FROM Ogrenciler\nORDER BY Ad ASC;',
        'explanation': 'ORDER BY sıralama yapar. ASC artan, DESC azalan sıralamadır.',
      };
    } else if (title.contains('distinct')) {
      return {
        'title': 'Tekrarsız Şehirleri Listele!',
        'task': 'Öğrencilerin farklı şehirlerini listele.',
        'code': 'SELECT DISTINCT Sehir\nFROM Ogrenciler;',
        'explanation': 'DISTINCT tekrar eden değerleri tekilleştirir.',
      };
    } else if (title.contains('update')) {
      return {
        'title': 'Öğrenci Bilgisini Güncelle!',
        'task': 'ID değeri 1 olan öğrencinin şehrini Ankara yap.',
        'code': "UPDATE Ogrenciler\n"
            "SET Sehir = N'Ankara'\n"
            "WHERE ID = 1;",
        'explanation': 'UPDATE kayıtları günceller. WHERE hangi kaydın değişeceğini belirler.',
      };
    } else if (title.contains('delete')) {
      return {
        'title': 'Kayıt Sil!',
        'task': 'ID değeri 5 olan öğrenciyi sil.',
        'code': 'DELETE FROM Ogrenciler\nWHERE ID = 5;',
        'explanation': 'DELETE kayıt siler. WHERE kullanılmazsa tablodaki bütün kayıtlar silinebilir.',
      };
    } else if (title.contains('like')) {
      return {
        'title': 'LIKE ile Arama Yap!',
        'task': 'Adı A harfiyle başlayan öğrencileri listele.',
        'code': "SELECT * FROM Ogrenciler\n"
            "WHERE Ad LIKE N'A%';",
        'explanation': 'LIKE metinlerde desen arar. % sıfır veya daha fazla karakteri temsil eder.',
      };
    } else if (title.contains('between')) {
      return {
        'title': 'Aralık Belirle!',
        'task': 'Yaşı 18 ile 25 arasında olan öğrencileri listele.',
        'code': 'SELECT * FROM Ogrenciler\n'
            'WHERE Yas BETWEEN 18 AND 25;',
        'explanation': 'BETWEEN belirtilen iki değer arasındaki kayıtları getirir. Sınır değerleri de dahildir.',
      };
    } else if (title.contains(' in')) {
      return {
        'title': 'IN ile Birden Fazla Değer!',
        'task': 'Ankara, İstanbul veya İzmir şehirlerinde yaşayan öğrencileri getir.',
        'code': "SELECT * FROM Ogrenciler\n"
            "WHERE Sehir IN (N'Ankara', N'İstanbul', N'İzmir');",
        'explanation': 'IN bir sütunun birden fazla olası değerden biri olup olmadığını kontrol eder.',
      };
    } else if (title.contains('count') ||
        title.contains('sum') ||
        title.contains('avg')) {
      return {
        'title': 'COUNT, SUM ve AVG Kullan!',
        'task': 'Ogrenciler tablosundaki öğrenci sayısını hesapla.',
        'code': 'SELECT COUNT(*) FROM Ogrenciler;',
        'explanation': 'COUNT kayıt sayısını hesaplar. SUM toplamı, AVG ortalamayı bulur.',
      };
    } else if (title.contains('min') ||
        title.contains('max')) {
      return {
        'title': 'En Küçük ve En Büyük Değer!',
        'task': 'Öğrencilerin en yüksek yaşını bul.',
        'code': 'SELECT MAX(Yas) FROM Ogrenciler;',
        'explanation': 'MAX en büyük, MIN en küçük değeri getirir.',
      };
    } else if (title.contains('group by')) {
      return {
        'title': 'Verileri Grupla!',
        'task': 'Öğrencileri şehirlerine göre grupla ve her şehirde kaç öğrenci olduğunu bul.',
        'code': 'SELECT Sehir, COUNT(*)\n'
            'FROM Ogrenciler\n'
            'GROUP BY Sehir;',
        'explanation': 'GROUP BY aynı değere sahip kayıtları gruplar. COUNT grup başına kayıt sayısını bulur.',
      };
    } else if (title.contains('having')) {
      return {
        'title': 'Gruplara Koşul Uygula!',
        'task': 'En az 2 öğrencisi olan şehirleri listele.',
        'code': 'SELECT Sehir, COUNT(*)\n'
            'FROM Ogrenciler\n'
            'GROUP BY Sehir\n'
            'HAVING COUNT(*) >= 2;',
        'explanation': 'HAVING gruplara koşul uygular. WHERE ise gruplama öncesi kayıtları filtreler.',
      };
    } else if (title.contains('join')) {
      return {
        'title': 'İki Tabloyu Birleştir!',
        'task': 'Ogrenciler ve Bolumler tablolarını BolumID sütununa göre birleştir.',
        'code': 'SELECT *\n'
            'FROM Ogrenciler\n'
            'INNER JOIN Bolumler\n'
            'ON Ogrenciler.BolumID = Bolumler.BolumID;',
        'explanation': 'INNER JOIN iki tabloda eşleşen kayıtları birleştirir. ON eşleşme koşulunu belirtir.',
      };
    } else if (title.contains('subquery')) {
      return {
        'title': 'Alt Sorgu Yaz!',
        'task': 'Ortalama yaştan büyük yaştaki öğrencileri listele.',
        'code': 'SELECT * FROM Ogrenciler\n'
            'WHERE Yas > (SELECT AVG(Yas) FROM Ogrenciler);',
        'explanation': 'Alt sorgu başka bir SQL sorgusunun içinde çalışır.',
      };
    } else if (title.contains('view')) {
      return {
        'title': 'VIEW Oluştur!',
        'task': 'OgrenciListesi adında bir görünüm oluştur ve öğrencilerin adlarını listele.',
        'code': 'CREATE VIEW OgrenciListesi AS\n'
            'SELECT Ad FROM Ogrenciler;',
        'explanation': 'VIEW kayıtlı bir sorgu gibi davranan sanal tablodur.',
      };
    } else if (title.contains('stored procedure') ||
        title.contains('stored procedures')) {
      return {
        'title': 'Stored Procedure Oluştur!',
        'task': 'OgrencileriGetir adında öğrencileri listeleyen bir prosedür oluştur.',
        'code': 'CREATE PROCEDURE OgrencileriGetir\n'
            'AS\n'
            'BEGIN\n'
            'SELECT * FROM Ogrenciler;\n'
            'END;',
        'explanation': 'Stored Procedure tekrar kullanılabilen SQL komutlarını saklar.',
      };
    } else if (title.contains('transaction')) {
      return {
        'title': 'Transaction Kullan!',
        'task': 'Bir transaction başlat, ardından işlemi tamamla.',
        'code': 'BEGIN TRANSACTION;\n'
            'COMMIT TRANSACTION;',
        'explanation': 'BEGIN TRANSACTION işlem başlatır. COMMIT yapılan değişiklikleri onaylar.',
      };
    } else if (title.contains('index')) {
      return {
        'title': 'Index Oluştur!',
        'task': 'Ogrenciler tablosunun Ad sütununda indeks oluştur.',
        'code': 'CREATE INDEX IX_Ogrenciler_Ad\n'
            'ON Ogrenciler (Ad);',
        'explanation': 'INDEX belirli sütunlarda arama işlemlerini hızlandırmaya yardımcı olur.',
      };
    } else if (title.contains('proje') ||
        title.contains('otomasyon')) {
      return {
        'title': 'Öğrenci Otomasyonu Sorgusu!',
        'task': 'Notu 50 ve üzeri olan öğrencileri listele.',
        'code': 'SELECT * FROM Ogrenciler\n'
            'WHERE Not >= 50;',
        'explanation': 'Bu sorgu öğrenci otomasyonunda başarılı öğrencileri listelemek için kullanılabilir.',
      };
    }

    return {
      'title': 'SQL Komutunu Yaz!',
      'task': 'Ogrenciler tablosundaki bütün kayıtları listele.',
      'code': 'SELECT * FROM Ogrenciler;',
      'explanation': 'SELECT verileri listelemek için kullanılır. Yıldız işareti bütün sütunları seçer.',
    };
  }

  String get practiceTitle => practiceInfo['title']!;
  String get practiceTask => practiceInfo['task']!;
  String get exampleCode => practiceInfo['code']!;
  String get explanation => practiceInfo['explanation']!;

  void _checkAnswer() {
    final userAnswer = _controller.text
        .trim()
        .replaceAll(RegExp(r'\s+'), '')
        .replaceAll(';', '')
        .toLowerCase();

    final correctAnswer = exampleCode
        .trim()
        .replaceAll(RegExp(r'\s+'), '')
        .replaceAll(';', '')
        .toLowerCase();

    setState(() {
      _isCorrect =
          userAnswer.isNotEmpty &&
              userAnswer == correctAnswer;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.terminal_rounded,
              color: Color(0xFF67DCC5),
              size: 32,
            ),
            const SizedBox(height: 12),
            Text(
              practiceTitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Görev: $practiceTask',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _controller,
              maxLines: 5,
              style: const TextStyle(
                color: Color(0xFF67DCC5),
                fontFamily: 'monospace',
                fontSize: 14,
              ),
              decoration: InputDecoration(
                hintText: 'SQL komutunu buraya yaz...',
                hintStyle: const TextStyle(
                  color: Colors.white38,
                ),
                filled: true,
                fillColor: const Color(0xFF090F20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _checkAnswer,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Cevabımı Kontrol Et'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF67DCC5),
                  foregroundColor: const Color(0xFF10172D),
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
            if (_isCorrect != null) ...[
              const SizedBox(height: 12),
              Text(
                _isCorrect!
                    ? 'Harika! Cevabın doğru.'
                    : 'Henüz doğru değil. Tekrar dene!',
                style: TextStyle(
                  color: _isCorrect!
                      ? Colors.greenAccent
                      : Colors.orangeAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _showExample = !_showExample;
                  });
                },
                icon: const Icon(Icons.lightbulb_outline),
                label: Text(
                  _showExample
                      ? 'Örnek Cevabı Gizle'
                      : 'Örnek Cevabı Göster',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
            if (_showExample) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Örnek doğru komut:',
                      style: TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      exampleCode,
                      style: const TextStyle(
                        color: Color(0xFF67DCC5),
                        fontFamily: 'monospace',
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      explanation,
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
class DailyGoalCard extends StatefulWidget {
  final bool isDark;

  const DailyGoalCard({
    super.key,
    required this.isDark,
  });

  @override
  State<DailyGoalCard> createState() => _DailyGoalCardState();
}

class _DailyGoalCardState extends State<DailyGoalCard> {
  static const int dailyGoalSeconds = 30 * 60;

  int studySeconds = 0;
  bool isRunning = false;
  Timer? studyTimer;

  String dateKey = '';

  String getTodayKey() {
    final now = DateTime.now();
    return '${now.year}_${now.month}_${now.day}';
  }

  String get storageKey => 'learnify_daily_study_$dateKey';

  @override
  void initState() {
    super.initState();
    dateKey = getTodayKey();
    loadProgress();
  }

  Future<void> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final savedSeconds = prefs.getInt(storageKey) ?? 0;

    if (!mounted) return;

    setState(() {
      studySeconds = savedSeconds;
    });
  }

  Future<void> saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(storageKey, studySeconds);
  }

  void toggleTimer() {
    if (isRunning) {
      studyTimer?.cancel();

      setState(() {
        isRunning = false;
      });

      saveProgress();
      return;
    }

    setState(() {
      isRunning = true;
    });

    studyTimer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (dateKey != getTodayKey()) {
          dateKey = getTodayKey();
          studySeconds = 0;
        }

        setState(() {
          studySeconds++;
        });

        if (studySeconds % 5 == 0) {
          saveProgress();
        }
      },
    );
  }

  String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    studyTimer?.cancel();
    saveProgress();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress =
    (studySeconds / dailyGoalSeconds).clamp(0.0, 1.0);

    final isCompleted = studySeconds >= dailyGoalSeconds;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF8D7CF6),
            Color(0xFF6256C9),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'GÜNLÜK HEDEFİN',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isCompleted
                ? 'Harika! Günlük hedefini tamamladın!'
                : 'Her gün biraz daha ilerle!',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Bugünkü öğrenme süren: ${formatTime(studySeconds)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '0 dakika',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                '${(progress * 100).round()}% tamamlandı',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const Text(
                '30 dakika',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: toggleTimer,
              icon: Icon(
                isRunning
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                isRunning
                    ? 'Çalışmayı Durdur'
                    : isCompleted
                    ? 'Devam Et'
                    : 'Çalışmaya Başla',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF6256C9),
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

