import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AlnoorAlfatimiApp());
}

class AlnoorAlfatimiApp extends StatelessWidget {
  const AlnoorAlfatimiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'النور الفاطمي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0B3B2D),
        scaffoldBackgroundColor: const Color(0xFFF6F4EE),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B3B2D),
          secondary: const Color(0xFFD4AF37),
        ),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainHomeScreen(),
      ),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeDashboardPage(),
    QuranPage(),
    TasbihPage(),
    PrayerTimesPage(),
  ];

  void _showDonationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: const Color(0xFFFDFBF7),
          title: const Row(
            children: [
              Icon(Icons.favorite, color: Color(0xFFD4AF37)),
              SizedBox(width: 8),
              Text(
                'دعم وتطوير التطبيق',
                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0B3B2D)),
              ),
            ],
          ),
          content: const Text(
            'تواصل مع المطور لإتمام عملية التبرع والمساهمة في استمرار تطوير تطبيق النور الفاطمي:\n\n(أ. م. محمد عبدالواحد الهمداني)',
            style: TextStyle(fontSize: 17, height: 1.6),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text(
                'إغلاق',
                style: TextStyle(color: Color(0xFF0B3B2D), fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B3B2D),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final uri = Uri.parse('https://wa.me/967770000000');
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.chat, size: 18),
              label: const Text('تواصل الآن'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B3B2D),
        foregroundColor: Colors.white,
        elevation: 4,
        centerTitle: true,
        title: const Column(
          children: [
            Text(
              'النور الفاطمي',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFFD4AF37)),
            ),
            Text(
              'إعداد: أ. م. محمد عبدالواحد الهمداني',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'دعم التطبيق',
            icon: const Icon(Icons.favorite, color: Color(0xFFD4AF37)),
            onPressed: _showDonationDialog,
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0x33D4AF37),
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFF0B3B2D)),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book, color: Color(0xFF0B3B2D)),
            label: 'القرآن الكريم',
          ),
          NavigationDestination(
            icon: Icon(Icons.fingerprint),
            selectedIcon: Icon(Icons.fingerprint, color: Color(0xFF0B3B2D)),
            label: 'المسبحة',
          ),
          NavigationDestination(
            icon: Icon(Icons.access_time),
            selectedIcon: Icon(Icons.access_time_filled, color: Color(0xFF0B3B2D)),
            label: 'المواقيت',
          ),
        ],
      ),
    );
  }
}

class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    HijriCalendar.setLocal('ar');
    final hijri = HijriCalendar.now();
    final now = DateTime.now();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0B3B2D), Color(0xFF135441)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFD4AF37), width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'التقويم الهجري والفاطمي',
                style: TextStyle(color: Color(0xFFD4AF37), fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '${hijri.toFormat("dd MMMM yyyy")} هـ',
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'الموافق: ${now.year}/${now.month}/${now.day} م',
                style: const TextStyle(color: Colors.white70, fontSize: 15),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أذكار الصباح والمساء المختارة',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2D)),
                ),
                Divider(color: Color(0xFFD4AF37)),
                SizedBox(height: 6),
                Text(
                  '«اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَآلِ مُحَمَّدٍ، وَعَجِّلْ فَرَجَهُمْ، وَاجْعَلْنَا مِنْ أَنْصَارِهِمْ وَأَعْوَانِهِمْ»',
                  style: TextStyle(fontSize: 18, height: 1.8, color: Colors.black87),
                ),
                SizedBox(height: 12),
                Text(
                  '«سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ»',
                  style: TextStyle(fontSize: 18, height: 1.8, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  List<dynamic> _surahs = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadQuran();
  }

  Future<void> _loadQuran() async {
    try {
      final raw = await rootBundle.loadString('assets/quran.json');
      final data = json.decode(raw);
      setState(() {
        _surahs = data is List ? data : [];
        _loading = false;
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFF0B3B2D)));
    }
    if (_surahs.isEmpty) {
      return const Center(child: Text('جاري تهيئة المصحف الشريف...'));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: _surahs.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final surah = _surahs[index] as Map<String, dynamic>;
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFF0B3B2D),
            child: Text(
              '${surah['id'] ?? index + 1}',
              style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 14),
            ),
          ),
          title: Text(
            'سورة ${surah['name'] ?? ''}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2D)),
          ),
          subtitle: Text('عدد الآيات: ${surah['total_verses'] ?? ''}'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFFD4AF37)),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Directionality(
                  textDirection: TextDirection.rtl,
                  child: SurahDetailScreen(surah: surah),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class SurahDetailScreen extends StatefulWidget {
  final Map<String, dynamic> surah;
  const SurahDetailScreen({super.key, required this.surah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _isSpeaking = false;

  Future<void> _speakSurah(String fullText) async {
    if (_isSpeaking) {
      await _tts.stop();
      setState(() => _isSpeaking = false);
    } else {
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.45);
      setState(() => _isSpeaking = true);
      await _tts.speak(fullText);
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<dynamic> verses = (widget.surah['verses'] as List<dynamic>?) ?? [];
    final String joinedVerses = verses.map((v) => '${v['text']} ﴿${v['id']}﴾').join(' ');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B3B2D),
        foregroundColor: Colors.white,
        title: Text('سورة ${widget.surah['name']}', style: const TextStyle(color: Color(0xFFD4AF37))),
        actions: [
          IconButton(
            icon: Icon(_isSpeaking ? Icons.stop_circle : Icons.volume_up, color: const Color(0xFFD4AF37)),
            onPressed: () => _speakSurah(verses.map((v) => v['text']).join(' ')),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            if ((widget.surah['id'] ?? 0) != 1 && (widget.surah['id'] ?? 0) != 9)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text(
                  'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2D)),
                ),
              ),
            Text(
              joinedVerses,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 23, height: 2.1, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});

  @override
  State<TasbihPage> createState() => _TasbihPageState();
}

class _TasbihPageState extends State<TasbihPage> {
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _loadCount();
  }

  Future<void> _loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _count = prefs.getInt('tasbih_count') ?? 0);
  }

  Future<void> _increment() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _count++);
    await prefs.setInt('tasbih_count', _count);
  }

  Future<void> _reset() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _count = 0);
    await prefs.setInt('tasbih_count', 0);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'المسبحة الفاطمية الإلكترونية',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2D)),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: _increment,
            child: Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0B3B2D),
                border: Border.all(color: const Color(0xFFD4AF37), width: 6),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12)],
              ),
              child: Center(
                child: Text(
                  '$_count',
                  style: const TextStyle(fontSize: 54, fontWeight: FontWeight.bold, color: Color(0xFFD4AF37)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
              foregroundColor: const Color(0xFF0B3B2D),
            ),
            onPressed: _reset,
            icon: const Icon(Icons.refresh),
            label: const Text('تصفير العداد', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}

class PrayerTimesPage extends StatelessWidget {
  const PrayerTimesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prayers = [
      {'name': 'صلاة الفجر', 'time': '04:55 ص'},
      {'name': 'الشروق', 'time': '06:15 ص'},
      {'name': 'صلاة الظهر', 'time': '12:05 م'},
      {'name': 'صلاة العصر', 'time': '03:15 م'},
      {'name': 'صلاة المغرب', 'time': '05:45 م'},
      {'name': 'صلاة العشاء', 'time': '07:05 م'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: prayers.length,
      itemBuilder: (context, index) {
        final p = prayers[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            leading: const Icon(Icons.mosque, color: Color(0xFF0B3B2D)),
            title: Text(p['name']!, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            trailing: Text(
              p['time']!,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2D)),
            ),
          ),
        );
      },
    );
  }
}
