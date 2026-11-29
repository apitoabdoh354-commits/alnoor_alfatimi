import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart' hide TextDirection;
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
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A4D3C),
          primary: const Color(0xFF0A4D3C),
          secondary: const Color(0xFFD4AF37),
          surface: const Color(0xFFFDFBF7),
        ),
        textTheme: GoogleFonts.amiriTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A4D3C),
          foregroundColor: Color(0xFFD4AF37),
          centerTitle: true,
          elevation: 2,
        ),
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
    DashboardTab(),
    QuranTab(),
    TasbihTab(),
    AdhkarTab(),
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
              Icon(Icons.favorite, color: Colors.redAccent),
              SizedBox(width: 8),
              Text(
                'دعم وتطوير التطبيق',
                style: TextStyle(
                  color: Color(0xFF0A4D3C),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'جزاكم الله خيراً على مساهمتكم في نشر الخير ودعم استمرار وتطوير تطبيق النور الفاطمي.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              SizedBox(height: 16),
              Text(
                'تواصل مع المطور لإتمام عملية التبرع:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              SizedBox(height: 6),
              Text(
                'أ. م. محمد عبدالواحد الهمداني',
                style: TextStyle(
                  color: Color(0xFF0A4D3C),
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إغلاق', style: TextStyle(color: Color(0xFF0A4D3C))),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0A4D3C),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final uri = Uri.parse('https://wa.me/967770000000');
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.chat),
              label: const Text('تواصل واتساب'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: const Column(
          children: [
            Text(
              'النور الفاطمي',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'إعداد: أ. م. محمد عبدالواحد الهمداني',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'التبرع ودعم التطبيق',
            icon: const Icon(Icons.favorite, color: Colors.redAccent),
            onPressed: _showDonationDialog,
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFF0A4D3C).withOpacity(0.15),
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.mosque_outlined),
            selectedIcon: Icon(Icons.mosque, color: Color(0xFF0A4D3C)),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book, color: Color(0xFF0A4D3C)),
            label: 'القرآن الكريم',
          ),
          NavigationDestination(
            icon: Icon(Icons.fingerprint_outlined),
            selectedIcon: Icon(Icons.fingerprint, color: Color(0xFF0A4D3C)),
            label: 'المسبحة',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome, color: Color(0xFF0A4D3C)),
            label: 'الأذكار',
          ),
        ],
      ),
    );
  }
}

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final hijri = HijriCalendar.now();
    final miladi = DateFormat('yyyy/MM/dd').format(DateTime.now());

    final prayers = [
      {'name': 'الفجر', 'time': '05:05 ص'},
      {'name': 'الشروق', 'time': '06:22 ص'},
      {'name': 'الظهر', 'time': '12:08 م'},
      {'name': 'العصر', 'time': '03:18 م'},
      {'name': 'المغرب', 'time': '05:45 م'},
      {'name': 'العشاء', 'time': '07:02 م'},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0A4D3C), Color(0xFF063227)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFD4AF37), width: 1.5),
          ),
          child: Column(
            children: [
              const Text(
                'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'التقويم الهجري: ${hijri.hDay} / ${hijri.hMonth} /${hijri.hYear} هـ',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 4),
              Text(
                'التقويم الميلادي: $miladi م',
                style: const TextStyle(color: Colors.white70, fontSize: 15),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'مواقيت الصلاة اليومية',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0A4D3C),
          ),
        ),
        const SizedBox(height: 10),
        ...prayers.map(
          (p) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: const Icon(Icons.access_time_filled, color: Color(0xFF0A4D3C)),
              title: Text(
                p['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              trailing: Text(
                p['time']!,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A4D3C),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<dynamic> _surahs = [];
  List<dynamic> _filtered = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadQuran();
  }

  Future<void> _loadQuran() async {
    try {
      final raw = await rootBundle.loadString('assets/quran.json');
      final data = json.decode(raw) as List<dynamic>;
      setState(() {
        _surahs = data;
        _filtered = data;
        _loading = false;
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  void _search(String q) {
    setState(() {
      _filtered = _surahs
          .where((s) =>
              s['name'].toString().contains(q) ||
              s['id'].toString() == q.trim())
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            onChanged: _search,
            decoration: InputDecoration(
              hintText: 'ابحث باسم السورة أو رقمها...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _filtered.length,
            itemBuilder: (context, index) {
              final surah = _filtered[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF0A4D3C),
                    foregroundColor: const Color(0xFFD4AF37),
                    child: Text('${surah['id']}'),
                  ),
                  title: Text(
                    'سورة ${surah['name']}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('عدد الآيات: ${surah['total_verses']}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Directionality(
                          textDirection: TextDirection.rtl,
                          child: SurahReaderScreen(surah: surah),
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
    );
  }
}

class SurahReaderScreen extends StatefulWidget {
  final dynamic surah;
  const SurahReaderScreen({super.key, required this.surah});

  @override
  State<SurahReaderScreen> createState() => _SurahReaderScreenState();
}

class _SurahReaderScreenState extends State<SurahReaderScreen> {
  final FlutterTts _tts = FlutterTts();
  int _repeatCount = 1;
  bool _isSpeaking = false;

  @override
  void initState() {
    super.initState();
    _tts.setLanguage('ar-SA');
    _tts.setSpeechRate(0.45);
  }

  Future<void> _speakWithRepeat(String text) async {
    setState(() => _isSpeaking = true);
    for (int i = 0; i < _repeatCount; i++) {
      if (!_isSpeaking) break;
      await _tts.speak(text);
      await _tts.awaitSpeakCompletion(true);
    }
    if (mounted) setState(() => _isSpeaking = false);
  }

  Future<void> _stopSpeech() async {
    await _tts.stop();
    if (mounted) setState(() => _isSpeaking = false);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final verses = widget.surah['verses'] as List<dynamic>;
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: Text('سورة ${widget.surah['name']}'),
        actions: [
          DropdownButton<int>(
            value: _repeatCount,
            dropdownColor: const Color(0xFF0A4D3C),
            style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold),
            underline: const SizedBox(),
            items: [1, 2, 3, 5, 7, 10]
                .map((c) => DropdownMenuItem(value: c, child: Text('تكرار $c×')))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _repeatCount = v);
            },
          ),
          if (_isSpeaking)
            IconButton(
              icon: const Icon(Icons.stop_circle, color: Colors.redAccent),
              onPressed: _stopSpeech,
            ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: verses.length,
        itemBuilder: (context, idx) {
          final v = verses[idx];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${v['text']} ﴿${v['id']}﴾',
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 23, height: 1.8),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      tooltip: 'استماع وتكرار للحفظ',
                      icon: const Icon(Icons.volume_up, color: Color(0xFF0A4D3C)),
                      onPressed: () => _speakWithRepeat(v['text'].toString()),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class TasbihTab extends StatefulWidget {
  const TasbihTab({super.key});

  @override
  State<TasbihTab> createState() => _TasbihTabState();
}

class _TasbihTabState extends State<TasbihTab> {
  int _count = 0;
  int _selectedDhikr = 0;

  final List<String> _adhkar = [
    'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
    'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ وَأَتُوبُ إِلَيْهِ',
    'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَآلِ مُحَمَّدٍ',
    'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ',
    'سُبْحَانَ اللَّهِ، وَالْحَمْدُ لِلَّهِ، وَلَا إِلَهَ إِلَّا اللَّهُ، وَاللَّهُ أَكْبَرُ',
  ];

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
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DropdownButtonFormField<int>(
            value: _selectedDhikr,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              filled: true,
              fillColor: Colors.white,
            ),
            items: List.generate(
              _adhkar.length,
              (i) => DropdownMenuItem(value: i, child: Text(_adhkar[i])),
            ),
            onChanged: (v) {
              if (v != null) setState(() => _selectedDhikr = v);
            },
          ),
          const SizedBox(height: 30),
          Text(
            '$_count',
            style: const TextStyle(
              fontSize: 68,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A4D3C),
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: _increment,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0A4D3C),
                border: Border.all(color: const Color(0xFFD4AF37), width: 4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0A4D3C).withOpacity(0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'سبّح',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          TextButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.refresh, color: Colors.redAccent),
            label: const Text('تصفير العداد', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}

class AdhkarTab extends StatelessWidget {
  const AdhkarTab({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'title': 'دعاء الصباح والمساء',
        'body': 'اللَّهُمَّ بِكَ أَصْبَحْنَا وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ.'
      },
      {
        'title': 'سيد الاستغفار',
        'body': 'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَ
