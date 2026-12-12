import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

const Color forest = Color(0xFF123D32);
const Color darkForest = Color(0xFF092A23);
const Color gold = Color(0xFFC9A45C);
const Color pageColor = Color(0xFFFFF9EA);

const List<Map<String, dynamic>> _offlineSurahs = [
  {'number': 1, 'name': 'الفاتحة', 'page': 1},
  {'number': 2, 'name': 'البقرة', 'page': 2},
  {'number': 3, 'name': 'آل عمران', 'page': 50},
  {'number': 4, 'name': 'النساء', 'page': 77},
  {'number': 5, 'name': 'المائدة', 'page': 106},
  {'number': 6, 'name': 'الأنعام', 'page': 128},
  {'number': 7, 'name': 'الأعراف', 'page': 151},
  {'number': 8, 'name': 'الأنفال', 'page': 177},
  {'number': 9, 'name': 'التوبة', 'page': 187},
  {'number': 10, 'name': 'يونس', 'page': 208},
  {'number': 11, 'name': 'هود', 'page': 221},
  {'number': 12, 'name': 'يوسف', 'page': 235},
  {'number': 13, 'name': 'الرعد', 'page': 249},
  {'number': 14, 'name': 'إبراهيم', 'page': 255},
  {'number': 15, 'name': 'الحجر', 'page': 262},
  {'number': 16, 'name': 'النحل', 'page': 267},
  {'number': 17, 'name': 'الإسراء', 'page': 282},
  {'number': 18, 'name': 'الكهف', 'page': 293},
  {'number': 19, 'name': 'مريم', 'page': 305},
  {'number': 20, 'name': 'طه', 'page': 312},
  {'number': 21, 'name': 'الأنبياء', 'page': 322},
  {'number': 22, 'name': 'الحج', 'page': 332},
  {'number': 23, 'name': 'المؤمنون', 'page': 342},
  {'number': 24, 'name': 'النور', 'page': 350},
  {'number': 25, 'name': 'الفرقان', 'page': 359},
  {'number': 26, 'name': 'الشعراء', 'page': 367},
  {'number': 27, 'name': 'النمل', 'page': 377},
  {'number': 28, 'name': 'القصص', 'page': 385},
  {'number': 29, 'name': 'العنكبوت', 'page': 396},
  {'number': 30, 'name': 'الروم', 'page': 404},
  {'number': 31, 'name': 'لقمان', 'page': 411},
  {'number': 32, 'name': 'السجدة', 'page': 415},
  {'number': 33, 'name': 'الأحزاب', 'page': 418},
  {'number': 34, 'name': 'سبأ', 'page': 428},
  {'number': 35, 'name': 'فاطر', 'page': 434},
  {'number': 36, 'name': 'يس', 'page': 440},
  {'number': 37, 'name': 'الصافات', 'page': 446},
  {'number': 38, 'name': 'ص', 'page': 453},
  {'number': 39, 'name': 'الزمر', 'page': 458},
  {'number': 40, 'name': 'غافر', 'page': 467},
  {'number': 41, 'name': 'فصلت', 'page': 477},
  {'number': 42, 'name': 'الشورى', 'page': 483},
  {'number': 43, 'name': 'الزخرف', 'page': 489},
  {'number': 44, 'name': 'الدخان', 'page': 496},
  {'number': 45, 'name': 'الجاثية', 'page': 499},
  {'number': 46, 'name': 'الأحقاف', 'page': 502},
  {'number': 47, 'name': 'محمد', 'page': 507},
  {'number': 48, 'name': 'الفتح', 'page': 511},
  {'number': 49, 'name': 'الحجرات', 'page': 515},
  {'number': 50, 'name': 'ق', 'page': 518},
  {'number': 51, 'name': 'الذاريات', 'page': 520},
  {'number': 52, 'name': 'الطور', 'page': 523},
  {'number': 53, 'name': 'النجم', 'page': 526},
  {'number': 54, 'name': 'القمر', 'page': 528},
  {'number': 55, 'name': 'الرحمن', 'page': 531},
  {'number': 56, 'name': 'الواقعة', 'page': 534},
  {'number': 57, 'name': 'الحديد', 'page': 537},
  {'number': 58, 'name': 'المجادلة', 'page': 542},
  {'number': 59, 'name': 'الحشر', 'page': 545},
  {'number': 60, 'name': 'الممتحنة', 'page': 549},
  {'number': 61, 'name': 'الصف', 'page': 551},
  {'number': 62, 'name': 'الجمعة', 'page': 553},
  {'number': 63, 'name': 'المنافقون', 'page': 554},
  {'number': 64, 'name': 'التغابن', 'page': 556},
  {'number': 65, 'name': 'الطلاق', 'page': 558},
  {'number': 66, 'name': 'التحريم', 'page': 560},
  {'number': 67, 'name': 'الملك', 'page': 562},
  {'number': 68, 'name': 'القلم', 'page': 564},
  {'number': 69, 'name': 'الحاقة', 'page': 566},
  {'number': 70, 'name': 'المعارج', 'page': 568},
  {'number': 71, 'name': 'نوح', 'page': 570},
  {'number': 72, 'name': 'الجن', 'page': 572},
  {'number': 73, 'name': 'المزمل', 'page': 574},
  {'number': 74, 'name': 'المدثر', 'page': 575},
  {'number': 75, 'name': 'القيامة', 'page': 577},
  {'number': 76, 'name': 'الإنسان', 'page': 578},
  {'number': 77, 'name': 'المرسلات', 'page': 580},
  {'number': 78, 'name': 'النبأ', 'page': 582},
  {'number': 79, 'name': 'النازعات', 'page': 583},
  {'number': 80, 'name': 'عبس', 'page': 585},
  {'number': 81, 'name': 'التكوير', 'page': 586},
  {'number': 82, 'name': 'الانفطار', 'page': 587},
  {'number': 83, 'name': 'المطففين', 'page': 587},
  {'number': 84, 'name': 'الانشقاق', 'page': 589},
  {'number': 85, 'name': 'البروج', 'page': 590},
  {'number': 86, 'name': 'الطارق', 'page': 591},
  {'number': 87, 'name': 'الأعلى', 'page': 591},
  {'number': 88, 'name': 'الغاشية', 'page': 592},
  {'number': 89, 'name': 'الفجر', 'page': 593},
  {'number': 90, 'name': 'البلد', 'page': 594},
  {'number': 91, 'name': 'الشمس', 'page': 595},
  {'number': 92, 'name': 'الليل', 'page': 595},
  {'number': 93, 'name': 'الضحى', 'page': 596},
  {'number': 94, 'name': 'الشرح', 'page': 596},
  {'number': 95, 'name': 'التين', 'page': 597},
  {'number': 96, 'name': 'العلق', 'page': 597},
  {'number': 97, 'name': 'القدر', 'page': 598},
  {'number': 98, 'name': 'البينة', 'page': 598},
  {'number': 99, 'name': 'الزلزلة', 'page': 599},
  {'number': 100, 'name': 'العاديات', 'page': 599},
  {'number': 101, 'name': 'القارعة', 'page': 600},
  {'number': 102, 'name': 'التكاثر', 'page': 600},
  {'number': 103, 'name': 'العصر', 'page': 601},
  {'number': 104, 'name': 'الهمزة', 'page': 601},
  {'number': 105, 'name': 'الفيل', 'page': 601},
  {'number': 106, 'name': 'قريش', 'page': 602},
  {'number': 107, 'name': 'الماعون', 'page': 602},
  {'number': 108, 'name': 'الكوثر', 'page': 602},
  {'number': 109, 'name': 'الكافرون', 'page': 603},
  {'number': 110, 'name': 'النصر', 'page': 603},
  {'number': 111, 'name': 'المسد', 'page': 603},
  {'number': 112, 'name': 'الإخلاص', 'page': 604},
  {'number': 113, 'name': 'الفلق', 'page': 604},
  {'number': 114, 'name': 'الناس', 'page': 604},
];

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BsharQuranApp());
}

class BsharQuranApp extends StatelessWidget {
  const BsharQuranApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'قرآن كريم',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: forest),
          scaffoldBackgroundColor: const Color(0xFFF1EBDD),
          appBarTheme: const AppBarTheme(elevation: 0),
        ),
        home: const QuranReader(),
      );
}

class QuranReader extends StatefulWidget {
  const QuranReader({super.key});

  @override
  State<QuranReader> createState() => _QuranReaderState();
}

class _QuranReaderState extends State<QuranReader> {
  final PageController _pageController = PageController();
  int _pageNumber = 1;
  int _bookmarkPage = 0;
  final List<Map<String, dynamic>> _surahs = _offlineSurahs;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final lastPage = (prefs.getInt('lastPage') ?? 1).clamp(1, 604).toInt();
    final bookmark = (prefs.getInt('bookmarkPage') ?? 0).clamp(0, 604).toInt();
    if (!mounted) return;
    setState(() {
      _pageNumber = lastPage;
      _bookmarkPage = bookmark;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _pageController.hasClients) {
        _pageController.jumpToPage(lastPage - 1);
      }
    });
  }

  Future<void> _savePage(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('lastPage', page);
  }

  Future<void> _onPageChanged(int index) async {
    final page = index + 1;
    if (mounted) setState(() => _pageNumber = page);
    await _savePage(page);
  }

  Future<void> _goToPage(int value) async {
    final target = value.clamp(1, 604).toInt();
    if (_pageController.hasClients) {
      await _pageController.animateToPage(
        target - 1,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _openSurah(Map<String, dynamic> surah, BuildContext sheetContext) async {
    final firstPage = surah['page'] as int;
    Navigator.pop(sheetContext);
    await _goToPage(firstPage);
  }

  void _showSurahs() {
    String query = '';
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: pageColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: SizedBox(
              height: MediaQuery.of(sheetContext).size.height * 0.86,
              child: Column(children: [
                Container(
                  width: 42,
                  height: 5,
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  decoration: BoxDecoration(color: gold.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(9)),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(18, 12, 18, 10),
                  child: Row(children: [
                    Icon(Icons.menu_book_rounded, color: gold, size: 26),
                    SizedBox(width: 10),
                    Text('السور', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: forest)),
                    Spacer(),
                    Text('114 سورة', style: TextStyle(color: forest, fontWeight: FontWeight.w600)),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      hintText: 'ابحث باسم السورة...',
                      prefixIcon: const Icon(Icons.search, color: forest),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                    onChanged: (value) => setSheetState(() => query = value.trim()),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  child: Row(children: [
                    Expanded(child: _quickPageAction(
                      icon: Icons.history_rounded,
                      label: 'آخر قراءة • صفحة $_pageNumber',
                      onTap: () { Navigator.pop(sheetContext); _goToPage(_pageNumber); },
                    )),
                    const SizedBox(width: 8),
                    Expanded(child: _quickPageAction(
                      icon: Icons.bookmark_rounded,
                      label: 'المحفوظة',
                      onTap: () {
                        Navigator.pop(sheetContext);
                        if (_bookmarkPage > 0) {
                          _goToPage(_bookmarkPage);
                        } else {
                          ScaffoldMessenger.of(this.context).showSnackBar(
                            const SnackBar(content: Text('لم تحفظ صفحة بعد')),
                          );
                        }
                      },
                    )),
                  ]),
                ),
                Expanded(
                  child: Builder(builder: (context) {
                    final filtered = _surahs.where((surah) {
                      final name = surah['name'] as String;
                      return name.contains(query) || '${surah['number']}'.contains(query);
                    }).toList();
                    if (filtered.isEmpty) return const Center(child: Text('لا توجد سورة بهذا الاسم'));
                    return ListView.separated(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 18),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 7),
                      itemBuilder: (context, index) {
                        final surah = filtered[index];
                        final name = surah['name'] as String;
                        return Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(15),
                            onTap: () => _openSurah(surah, sheetContext),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
                              child: Row(children: [
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(color: forest, borderRadius: BorderRadius.circular(13)),
                                  alignment: Alignment.center,
                                  child: Text('${surah['number']}', style: const TextStyle(color: gold, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(width: 13),
                                Expanded(child: Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: forest))),
                                Text('صفحة ${surah['page']}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                                const Icon(Icons.chevron_left_rounded, color: gold),
                              ]),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  void _showContact() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: pageColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (sheetContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.support_agent_rounded, color: forest, size: 38),
              const SizedBox(height: 8),
              const Text('تواصل مع المطوّر', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
              const SizedBox(height: 5),
              const Text('يسعدنا استقبال اقتراحاتكم وملاحظاتكم', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 20),
              _contactButton(
                icon: Icons.chat_rounded,
                label: 'تواصل عبر واتساب',
                color: const Color(0xFF168A55),
                onTap: () => _openExternal(Uri.parse('https://wa.me/967773332124')),
              ),
              const SizedBox(height: 11),
              _contactButton(
                icon: Icons.camera_alt_rounded,
                label: 'تابعنا على إنستغرام',
                color: const Color(0xFF9A3C72),
                onTap: () => _openExternal(Uri.parse('https://www.instagram.com/sjn5t?gwpx=OTA0N2N1c250dGU3')),
              ),
              const SizedBox(height: 10),
              const Text('تطوير وبرمجة BSHAR', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
            ]),
          ),
        ),
      ),
    );
  }

  Future<void> _openExternal(Uri uri) async {
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذر فتح الرابط')));
      }
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذر فتح الرابط')));
    }
  }

  Widget _contactButton({required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        style: FilledButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      ),
    );
  }

  Widget _quickPageAction({required IconData icon, required String label, required VoidCallback onTap}) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label, overflow: TextOverflow.ellipsis),
      style: OutlinedButton.styleFrom(foregroundColor: forest, side: const BorderSide(color: gold), padding: const EdgeInsets.symmetric(vertical: 12)),
    );
  }

  void _showPageDialog() {
    final controller = TextEditingController(text: '$_pageNumber');
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('الانتقال إلى صفحة'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'أدخل رقم الصفحة من 1 إلى 604', border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
            FilledButton(
              onPressed: () {
                final value = int.tryParse(controller.text);
                Navigator.pop(dialogContext);
                if (value != null && value >= 1 && value <= 604) {
                  _goToPage(value);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('رقم الصفحة يجب أن يكون بين 1 و604')));
                }
              },
              child: const Text('انتقال'),
            ),
          ],
        ),
      ),
    ).then((_) => controller.dispose());
  }

  Future<void> _toggleBookmark() async {
    final next = _bookmarkPage == _pageNumber ? 0 : _pageNumber;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('bookmarkPage', next);
    if (!mounted) return;
    setState(() => _bookmarkPage = next);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(next == 0 ? 'تم حذف العلامة المرجعية' : 'تم حفظ موضع القراءة')),
    );
  }

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: darkForest,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: const Column(children: [
              Text('قرآن كريم', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
              Text('تطوير وبرمجة BSHAR', style: TextStyle(color: gold, fontSize: 11)),
            ]),
            actions: [
              IconButton(tooltip: 'تواصل مع المطوّر', onPressed: _showContact, icon: const Icon(Icons.support_agent_rounded, color: gold)),
              IconButton(tooltip: 'فهرس السور', onPressed: _showSurahs, icon: const Icon(Icons.menu_book_rounded)),
            ],
          ),
          body: Column(children: [
            Container(
              color: forest,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(children: [
                const Icon(Icons.auto_stories, color: gold, size: 20),
                const SizedBox(width: 9),
                const Expanded(child: Text('مصحف المدينة المنورة • صور الصفحات الأصلية', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
                Text('$_pageNumber / 604', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ]),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: 604,
                onPageChanged: _onPageChanged,
                itemBuilder: (context, index) {
                  final page = index + 1;
                  return Container(
                    margin: const EdgeInsets.fromLTRB(10, 10, 10, 8),
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: pageColor,
                      border: Border.all(color: gold, width: 1.2),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: const [BoxShadow(color: Color(0x18000000), blurRadius: 8, offset: Offset(0, 2))],
                    ),
                    child: Image.asset(
                      'assets/mushaf/$page.png',
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Text('تعذر عرض صورة الصفحة. أعد بناء التطبيق من GitHub Actions.', textAlign: TextAlign.center),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]),
              child: SafeArea(
                top: false,
                child: Row(children: [
                  IconButton(tooltip: 'الصفحة السابقة', onPressed: _pageNumber > 1 ? () => _goToPage(_pageNumber - 1) : null, icon: const Icon(Icons.chevron_right)),
                  Expanded(child: Slider(value: _pageNumber.toDouble(), min: 1, max: 604, divisions: 603, activeColor: forest, onChanged: (v) => _goToPage(v.round()))),
                  IconButton(tooltip: 'الصفحة التالية', onPressed: _pageNumber < 604 ? () => _goToPage(_pageNumber + 1) : null, icon: const Icon(Icons.chevron_left)),
                  IconButton(tooltip: 'حفظ موضع القراءة', onPressed: _toggleBookmark, icon: Icon(_bookmarkPage == _pageNumber ? Icons.bookmark : Icons.bookmark_border, color: _bookmarkPage == _pageNumber ? gold : forest)),
                  IconButton(tooltip: 'رقم الصفحة', onPressed: _showPageDialog, icon: const Icon(Icons.find_in_page, color: forest)),
                ]),
              ),
            ),
          ]),
        ),
      );
}
