
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  final List<Map<String, dynamic>> categories = const [
    {
      'name': 'Programlama Dilleri',
      'description': 'Python, Java, C ve daha fazlası',
      'icon': Icons.code_rounded,
      'color': Color(0xFF8D7CF6),
    },
    {
      'name': 'Web Geliştirme',
      'description': 'HTML, CSS, React ve JavaScript',
      'icon': Icons.web_rounded,
      'color': Color(0xFF36B8A0),
    },
    {
      'name': 'Mobil Geliştirme',
      'description': 'Flutter, Dart, Kotlin ve Swift',
      'icon': Icons.phone_android_rounded,
      'color': Color(0xFF5B9BEB),
    },
    {
      'name': 'Veritabanı',
      'description': 'SQL, MySQL ve PostgreSQL',
      'icon': Icons.storage_rounded,
      'color': Color(0xFFE5A34B),
    },
    {
      'name': 'Veri Bilimi ve Yapay Zekâ',
      'description': 'Veri analizi ve makine öğrenmesi',
      'icon': Icons.psychology_rounded,
      'color': Color(0xFFE17CA8),
    },
    {
      'name': 'Algoritmalar',
      'description': 'Algoritma ve veri yapıları',
      'icon': Icons.account_tree_rounded,
      'color': Color(0xFF49A9B8),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final textColor =
    isDark ? Colors.white : const Color(0xFF20243A);

    final subtitleColor =
    isDark ? const Color(0xFFD5D2FF) : const Color(0xFF626A83);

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
                      onToggleTheme: onToggleTheme,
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
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Kurs veya konu ara...',
                    hintStyle: TextStyle(color: subtitleColor),
                    prefixIcon: const Icon(
                      Icons.search,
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
                  ),
                ),

                const SizedBox(height: 25),

                Container(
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
                      const SizedBox(height: 10),
                      const Text(
                        'Her gün biraz daha ilerle!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Öğrenmek için bugün de harika bir gün.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 15),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: const LinearProgressIndicator(
                          value: 0.0,
                          minHeight: 8,
                          backgroundColor: Colors.white30,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '0 / 30 dakika',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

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

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: categories.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: 0.95,
                  ),

itemBuilder: (context, index) {
final category = categories[index];
final categoryColor = category['color'] as Color;

return InkWell(
borderRadius: BorderRadius.circular(20),
onTap: () {
final Map<String, List<String>> courses = {
'Programlama Dilleri': [
'Python',
'Java',
'C',
'C++',
'C#',
'JavaScript',
],
'Web Geliştirme': [
'HTML',
'CSS',
'JavaScript',
'React',
'PHP',
'TypeScript',
],
'Mobil Geliştirme': [
'Flutter',
'Dart',
'Kotlin',
'Swift',
],
'Veritabanı': [
'SQL',
'MySQL',
'SQL Server',
'PostgreSQL',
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

Navigator.push(
context,
MaterialPageRoute(
builder: (_) => CategoryCoursesScreen(
categoryName: category['name'] as String,
courseList:
courses[category['name']] ?? [],
isDark: isDark,
onToggleTheme: onToggleTheme,
),
),
);
},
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
const SizedBox(height: 5),
Text(
category['description'] as String,
maxLines: 2,
overflow: TextOverflow.ellipsis,
style: TextStyle(
color: subtitleColor,
fontSize: 10,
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
            const SizedBox(height: 35),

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
            const SizedBox(height: 22),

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
  final title = lessonTitle.toLowerCase();

  if (title.contains('sql nedir')) {
    return 'SQL, veritabanlarında bulunan verileri yönetmek ve sorgulamak için kullanılan bir dildir.';
  }

  if (title.contains('sql server')) {
    return 'SQL Server, Microsoft tarafından geliştirilen ilişkisel bir veritabanı yönetim sistemidir.';
  }

  if (title.contains('create table')) {
    return 'CREATE TABLE komutu, veritabanı içerisinde yeni bir tablo oluşturmak için kullanılır.';
  }

  if (title.contains('insert')) {
    return 'INSERT INTO komutu, oluşturduğumuz tablolara yeni kayıtlar eklememizi sağlar.';
  }

  if (title.contains('select')) {
    return 'SELECT komutu, veritabanındaki tablolardan istediğimiz bilgileri listelemek için kullanılır.';
  }

  if (title.contains('where')) {
    return 'WHERE komutu, belirli koşullara uyan kayıtları filtrelemek için kullanılır.';
  }

  if (title.contains('order by')) {
    return 'ORDER BY komutu, verileri belirlediğimiz sütuna göre sıralamamızı sağlar.';
  }

  return 'Veritabanlarının ne olduğunu, neden kullanıldığını ve nasıl çalıştığını öğreneceksin.';
}
List<Map<String, String>> get lessonContent {
  final title = lessonTitle.toLowerCase();

  if (title.contains('sql nedir')) {
    return [
      {
        'title': '1. SQL nedir?',
        'description': 'SQL, veritabanlarıyla iletişim kurmamızı sağlayan bir dildir. Verileri listelemek, eklemek, silmek ve güncellemek için kullanılır.',
      },
      {
        'title': '2. SQL ne işe yarar?',
        'description': 'Veritabanındaki bilgileri yönetmemizi sağlar. Örneğin öğrencileri listeleyebilir veya belirli bir öğrenciyi arayabiliriz.',
      },
      {
        'title': '3. SQL komutları',
        'description': 'SELECT verileri listeler. INSERT INTO veri ekler. UPDATE veriyi günceller. DELETE veri siler.',
      },
      {
        'title': '4. Küçük bir örnek',
        'description': 'SELECT * FROM Ogrenciler; komutu Ogrenciler tablosundaki bütün kayıtları listeler.',
      },
    ];
  }

  if (title.contains('sql server')) {
    return [
      {
        'title': '1. SQL Server nedir?',
        'description': 'SQL Server, Microsoft tarafından geliştirilen ilişkisel bir veritabanı yönetim sistemidir.',
      },
      {
        'title': '2. Ne işe yarar?',
        'description': 'Verileri saklamak, düzenlemek, sorgulamak ve yönetmek için kullanılır.',
      },
      {
        'title': '3. SSMS nedir?',
        'description': 'SQL Server Management Studio, SQL Server üzerinde işlemler yapmamızı sağlayan yönetim aracıdır.',
      },
      {
        'title': '4. Küçük bir örnek',
        'description': 'Bir okulun öğrenci bilgilerini SQL Server üzerinde saklayabilir ve gerektiğinde sorgulayabiliriz.',
      },
    ];
  }

  return [
    {
      'title': '1. Konunun amacı',
      'description': '$lessonTitle konusunun temel amacını ve veritabanlarında nasıl kullanıldığını öğreneceksin.',
    },
    {
      'title': '2. Nasıl kullanılır?',
      'description': 'Bu komut, SQL sorgularında belirli işlemleri gerçekleştirmek için kullanılır.',
    },
    {
      'title': '3. Küçük bir örnek',
      'description': 'SELECT * FROM Ogrenciler;',
    },
  ];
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
  const SqlQuizCard({super.key});

  @override
  State<SqlQuizCard> createState() => _SqlQuizCardState();
}

class _SqlQuizCardState extends State<SqlQuizCard> {
  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedAnswer;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Veritabanının temel amacı nedir?',
      'options': [
        'Bilgisayarı hızlandırmak',
        'Bilgileri düzenli saklamak ve yönetmek',
        'Ekran parlaklığını artırmak',
        'İnternet bağlantısı sağlamak',
      ],
      'answer': 1,
      'explanation':
      'Veritabanları bilgileri düzenli saklamamızı, bulmamızı ve yönetmemizi sağlar.',
    },
    {
      'question': 'Aşağıdakilerden hangisi veritabanına örnektir?',
      'options': [
        'Öğrenci kayıt sistemi',
        'Bilgisayarın duvar kâğıdı',
        'Ekran parlaklığı',
        'Klavye ışığı',
      ],
      'answer': 0,
      'explanation':
      'Öğrenci kayıt sisteminde öğrenci bilgileri düzenli olarak saklanır.',
    },
    {
      'question': 'Bir okul veritabanında hangisi saklanabilir?',
      'options': [
        'Öğrenci numarası',
        'Öğrencinin sınav notu',
        'Öğrencinin adı',
        'Hepsi',
      ],
      'answer': 3,
      'explanation':
      'Öğrenci numarası, adı ve sınav notu veritabanında saklanabilir.',
    },
    {
      'question': 'Veritabanı kullanmanın avantajı hangisidir?',
      'options': [
        'Bilgileri kaybetmek',
        'Bilgilere daha düzenli ulaşmak',
        'Bilgisayarı kapatmak',
        'Ekran görüntüsünü değiştirmek',
      ],
      'answer': 1,
      'explanation':
      'Veritabanları bilgileri düzenli tutar ve ihtiyaç duyulduğunda ulaşmayı kolaylaştırır.',
    },
    {
      'question': 'SQL hangi amaçla kullanılır?',
      'options': [
        'Resim çizmek',
        'Video düzenlemek',
        'Veritabanındaki verileri yönetmek',
        'Bilgisayarın sesini artırmak',
      ],
      'answer': 2,
      'explanation':
      'SQL, veritabanlarındaki verileri sorgulamak ve yönetmek için kullanılan bir dildir.',
    },
  ];

  void _selectAnswer(int index) {
    if (_selectedAnswer != null) return;

    setState(() {
      _selectedAnswer = index;

      if (index == _questions[_currentQuestion]['answer']) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      _currentQuestion++;
      _selectedAnswer = null;
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestion = 0;
      _score = 0;
      _selectedAnswer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentQuestion >= _questions.length) {
      return _buildResult();
    }

    final question = _questions[_currentQuestion];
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
                  'Soru ${_currentQuestion + 1}/5',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_currentQuestion + 1) / _questions.length,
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
              ),
            ),

            const SizedBox(height: 16),

            ...List.generate(options.length, (index) {
              final isSelected = _selectedAnswer == index;
              final isCorrect = index == correctAnswer;

              Color borderColor = Colors.white24;
              Color backgroundColor = Colors.transparent;

              if (_selectedAnswer != null && isCorrect) {
                borderColor = Colors.greenAccent;
                backgroundColor = Colors.green.withValues(alpha: 0.12);
              } else if (isSelected && !isCorrect) {
                borderColor = Colors.redAccent;
                backgroundColor = Colors.red.withValues(alpha: 0.12);
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _selectAnswer(index),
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

            if (_selectedAnswer != null) ...[
              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: _selectedAnswer == correctAnswer
                      ? Colors.green.withValues(alpha: 0.13)
                      : Colors.red.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedAnswer == correctAnswer
                          ? 'Doğru cevap!'
                          : 'Bu cevap doğru değil.',
                      style: TextStyle(
                        color: _selectedAnswer == correctAnswer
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
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(14),
                  ),
                  child: Text(
                    _currentQuestion == _questions.length - 1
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

  Widget _buildResult() {
    final percentage = (_score / _questions.length * 100).round();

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
              '$_score / ${_questions.length} doğru cevap',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _restartQuiz,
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
  const SqlPracticeCard({super.key});

  @override
  State<SqlPracticeCard> createState() =>
      _SqlPracticeCardState();
}

class _SqlPracticeCardState extends State<SqlPracticeCard> {
  int? selectedAnswer;
  bool isChecked = false;

  final List<String> options = [
    'Metin belgesi',
    'Veritabanı',
    'Resim dosyası',
    'Müzik dosyası',
  ];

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
            const Row(
              children: [
                Icon(
                  Icons.edit_note_rounded,
                  color: Color(0xFFB5A8FF),
                  size: 25,
                ),
                SizedBox(width: 8),
                Text(
                  'Alıştırma 1',
                  style: TextStyle(
                    color: Color(0xFFB5A8FF),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const Text(
              'Bir okulda öğrencilerin ad, soyad ve '
                  'öğrenci numaralarının saklanması gerekiyor. '
                  'Bu bilgileri düzenli şekilde saklamak için '
                  'ne kullanmalıyız?',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 15),
            ...List.generate(options.length, (index) {
              final isSelected = selectedAnswer == index;
              return Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: isChecked
                      ? null
                      : () {
                    setState(() {
                      selectedAnswer = index;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? primaryColor.withValues(alpha: 0.18)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? primaryColor
                            : Colors.white24,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isSelected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          color: primaryColor,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            options[index],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedAnswer == null || isChecked
                    ? null
                    : () {
                  setState(() {
                    isChecked = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
                child: const Text('Cevabımı Kontrol Et'),
              ),
            ),
            if (isChecked) ...[
              const SizedBox(height: 12),
              Text(
                selectedAnswer == 1
                    ? 'Doğru! Veritabanı bilgileri düzenli şekilde saklamamızı sağlar.'
                    : 'Tekrar düşün! Öğrenci bilgilerini düzenli saklamak için veritabanı kullanılır.',
                style: TextStyle(
                  color: selectedAnswer == 1
                      ? Colors.greenAccent
                      : Colors.orangeAccent,
                  fontSize: 14,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    selectedAnswer = null;
                    isChecked = false;
                  });
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Tekrar Dene'),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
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
              'Küçük sorularla öğrendiklerini pekiştir.',
              Icons.extension_rounded,
              const Color(0xFFB5A8FF),
                  () {
                _openActivity(
                  context,
                  'Mini Görevler',
                  const SqlPracticeCard(),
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
          '5 soruluk test ile bilgini ölç ve sonucunu gör.',
          Icons.emoji_events_rounded,
          const Color(0xFFFFC857),
              () {
            _openActivity(
              context,
              'Mini Sınav',
              const SqlQuizCard(),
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
  bool _showExample = false;
  bool? _isCorrect;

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
      _isCorrect = userAnswer == correctAnswer;
    });
  }

  String get practiceTitle {

    final title = widget.lessonTitle.toLowerCase();

    if (title.contains('veritabanı nedir')) {
      return 'İlk Veritabanını Oluştur!';
    } else if (title.contains('tablo') ||
        title.contains('satır') ||
        title.contains('sütun')) {
      return 'Öğrenci Tablosunu Oluştur!';
    } else if (title.contains('create database') ||
        title.contains('ilk veritabanımız')) {
      return 'CREATE DATABASE Komutunu Kullan!';
    } else if (title.contains('veri türleri')) {
      return 'Veri Türlerini Kullan!';
    } else if (title.contains('insert')) {
      return 'Tabloya Öğrenci Ekle!';
    } else if (title.contains('where')) {
      return 'Koşula Göre Veri Bul!';
    } else if (title.contains('order by')) {
      return 'Verileri Sırala!';
    } else if (title.contains('distinct')) {
      return 'Tekrarsız Şehirleri Listele!';
    } else if (title.contains('select')) {
      return 'Tablodaki Verileri Listele!';
    }

    return 'SQL Komutunu Yaz!';
  }

  String get practiceTask {
    final title = widget.lessonTitle.toLowerCase();

    if (title.contains('veritabanı nedir')) {
      return 'OkulDB adında yeni bir veritabanı oluşturmak için hangi komutu yazmalısın?';
    } else if (title.contains('tablo') ||
        title.contains('satır') ||
        title.contains('sütun')) {
      return 'Ogrenciler adında; OgrenciID, Ad ve Yas sütunlarından oluşan bir tablo oluştur.';
    } else if (title.contains('create database') ||
        title.contains('ilk veritabanımız')) {
      return 'KutuphaneDB adında bir veritabanı oluştur.';
    } else if (title.contains('veri türleri')) {
      return 'Ogrenciler tablosunda ID için INT, Ad için NVARCHAR(50) veri türlerini kullan.';
    } else if (title.contains('insert')) {
      return 'Ogrenciler tablosuna Ad ve Soyad bilgileriyle Ali Yılmaz kaydını ekle.';
    } else if (title.contains('where')) {
      return 'Ogrenciler tablosundan yalnızca Ordu şehrinde yaşayan öğrencileri listele.';
    } else if (title.contains('order by')) {
      return 'Ogrenciler tablosundaki öğrencileri Ad sütununa göre A’dan Z’ye sırala.';
    } else if (title.contains('distinct')) {
      return 'Ogrenciler tablosundaki farklı şehir isimlerini listele.';
    }

    return 'Ogrenciler tablosundaki bütün bilgileri listelemek için SQL komutunu yaz.';
  }

  String get exampleCode {
    final title = widget.lessonTitle.toLowerCase();

    if (title.contains('veritabanı nedir')) {
      return 'CREATE DATABASE OkulDB;';
    } else if (title.contains('tablo') ||
        title.contains('satır') ||
        title.contains('sütun')) {
      return 'CREATE TABLE Ogrenciler (\n'
          '  OgrenciID INT,\n'
          '  Ad NVARCHAR(50),\n'
          '  Yas INT\n'
          ');';
    } else if (title.contains('create database') ||
        title.contains('ilk veritabanımız')) {
      return 'CREATE DATABASE KutuphaneDB;';
    } else if (title.contains('veri türleri')) {
      return 'CREATE TABLE Ogrenciler (\n'
          '  ID INT,\n'
          '  Ad NVARCHAR(50)\n'
          ');';
    } else if (title.contains('insert')) {
      return "INSERT INTO Ogrenciler (Ad, Soyad)\n"
          "VALUES (N'Ali', N'Yılmaz');";
    } else if (title.contains('where')) {
      return "SELECT * FROM Ogrenciler\n"
          "WHERE Sehir = N'Ordu';";
    } else if (title.contains('order by')) {
      return 'SELECT * FROM Ogrenciler\n'
          'ORDER BY Ad ASC;';
    } else if (title.contains('distinct')) {
      return 'SELECT DISTINCT Sehir\n'
          'FROM Ogrenciler;';
    }

    return 'SELECT * FROM Ogrenciler;';
  }

  String get explanation {
    final title = widget.lessonTitle.toLowerCase();

    if (title.contains('veritabanı nedir')) {
      return 'CREATE DATABASE komutu yeni bir veritabanı oluşturur. '
          'OkulDB ise oluşturduğumuz veritabanının adıdır.';
    } else if (title.contains('tablo') ||
        title.contains('satır') ||
        title.contains('sütun')) {
      return 'CREATE TABLE yeni bir tablo oluşturur. '
          'INT tam sayı, NVARCHAR ise metin bilgileri için kullanılır.';
    } else if (title.contains('create database') ||
        title.contains('ilk veritabanımız')) {
      return 'CREATE DATABASE komutu, SQL Server üzerinde '
          'yeni bir veritabanı oluşturmak için kullanılır.';
    } else if (title.contains('veri türleri')) {
      return 'INT tam sayıları, NVARCHAR(50) ise en fazla '
          '50 karakterlik metinleri tutmak için kullanılır.';
    } else if (title.contains('insert')) {
      return 'INSERT INTO tabloya yeni kayıt ekler. '
          'VALUES ise eklenecek değerleri belirtir.';
    } else if (title.contains('where')) {
      return 'WHERE belirli bir koşulu sağlayan kayıtları '
          'filtrelemek için kullanılır.';
    } else if (title.contains('order by')) {
      return 'ORDER BY verileri sıralar. ASC küçükten büyüğe '
          'veya A’dan Z’ye sıralama yapar.';
    } else if (title.contains('distinct')) {
      return 'DISTINCT tekrar eden değerleri tekilleştirir.';
    }

    return 'SELECT verileri listelemek için, * ise bütün '
        'sütunları seçmek için kullanılır.';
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
                    _showExample = true;
                  });
                },
                icon: const Icon(Icons.lightbulb_outline),
                label: const Text('Örnek Cevabı Göster'),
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
