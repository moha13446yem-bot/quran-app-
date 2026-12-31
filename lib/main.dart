import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() => runApp(const QuranApp());

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, title: 'مختارات قرآنية', home: HomePage());
  }
}

class Reader {
  final String name;
  final String section;
  final List<List<String>> surahs;
  const Reader(this.name, this.section, this.surahs);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const green = Color(0xFF145B43);
  static const sections = [
    ['دار الحديث السلفية بمعبر', 'https://files.catbox.moe/k8zrf7.jpg'],
    ['دار الحديث السلفية بالفيوش', 'https://files.catbox.moe/m0dd3d.jpg'],
    ['بقية دور الحديث السلفية في اليمن', 'https://files.catbox.moe/cbz24e.jpg'],
  ];
  static const readers = [
    Reader('الشيخ عائض الربيعي', 'دار الحديث السلفية بمعبر', [['سورة الواقعة', 'https://files.catbox.moe/00x91n.mp3']]),
    Reader('القارئ عبد الرحمن البكالي', 'دار الحديث السلفية بمعبر', [['قريبًا إن شاء الله', '']]),
    Reader('القارئ محمد السالمي', 'دار الحديث السلفية بمعبر', [['سورة النمل', 'https://files.catbox.moe/16d5dc.m4a']]),
    Reader('القارئ يعقوب الأهنموي', 'دار الحديث السلفية بمعبر', [['ما تيسر من سورة التوبة', 'https://files.catbox.moe/0p2w8m.m4a']]),
    Reader('القارئ عمر الضالعي', 'دار الحديث السلفية بالفيوش', [['قريبًا إن شاء الله', '']]),
    Reader('القارئ محمد اللودري', 'دار الحديث السلفية بالفيوش', [['قريبًا إن شاء الله', '']]),
        Reciter('الشيخ شريف الردفاني', 'دار الحديث السلفية بالفيوش', [Surah('سورة البقرة', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0029.opus'), Surah('سورة الأنعام', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0031.opus')]),
    Reciter('الشيخ صديق الشميري', 'دار الحديث السلفية بالفيوش', [Surah('سورة الشعراء', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0028.opus')]),
    Reciter('الشيخ عبدالله اليهري', 'دار الحديث السلفية بالفيوش', [Surah('سورة الحج', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0027.opus')]),
        Reciter('الشيخ حسان الحديدي', 'دار الحديث السلفية بالفيوش', [Surah('سورة البقرة', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0030.opus'), Surah('سورة التوبة', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0032.opus'), Surah('سورة هود 1', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0033.opus'), Surah('سورة هود 2', 'https://github.com/moha13446/quran-app/releases/download/v1/AUD-20241027-WA0034.opus')]),
    Reader('الشيخ خالد الوصابي', 'بقية دور الحديث السلفية في اليمن', [['قريبًا إن شاء الله', '']]),
    Reader('الشيخ عبد القادر الصوملي', 'بقية دور الحديث السلفية في اليمن', [['قريبًا إن شاء الله', '']]),
    Reader('الشيخ وهبان المودعي', 'بقية دور الحديث السلفية في اليمن', [['قريبًا إن شاء الله', '']]),
    Reader('الشيخ صلاح الوصابي', 'بقية دور الحديث السلفية في اليمن', [['قريبًا إن شاء الله', '']]),
  ];
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F7F4),
        appBar: AppBar(backgroundColor: green, foregroundColor: Colors.white, centerTitle: true, title: const Text('مختارات قرآنية', style: TextStyle(fontWeight: FontWeight.bold))),
        body: Column(children: [
          Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(20)),
              child: const Column(children: [
                CircleAvatar(radius: 45, backgroundImage: NetworkImage('https://files.catbox.moe/cbz24e.jpg')),
                SizedBox(height: 12),
                Text('مختارات قرآنية', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('من دور الحديث السلفية اليمانية', style: TextStyle(color: Colors.white70)),
              ]),
            ),
            const SizedBox(height: 25),
            const Text('أقسام التلاوات', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: green)),
            const SizedBox(height: 15),
            ...sections.map((s) {
              final list = readers.where((r) => r.section == s[0]).toList();
              return Padding(
                padding: const EdgeInsets.only(bottom: 13),
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(radius: 28, backgroundImage: NetworkImage(s[1])),
                    title: Text(s[0], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 17),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ReadersPage(section: s[0], readers: list))),
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            const Center(child: Text('نسأل الله أن ينفع بها')),
          ])),
          Container(
            width: double.infinity, color: green, padding: const EdgeInsets.symmetric(vertical: 12),
            child: const Column(children: [
              Text('تصميم وتطوير: محمد الجيشاني', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text('جوال: 780100056', style: TextStyle(color: Color(0xFFD9A921), fontSize: 16, fontWeight: FontWeight.bold)),
            ]),
          ),
        ]),
      ),
    );
  }
}

class ReadersPage extends StatelessWidget {
  final String section;
  final List<Reader> readers;
  const ReadersPage({super.key, required this.section, required this.readers});
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F7F4),
        appBar: AppBar(backgroundColor: const Color(0xFF145B43), foregroundColor: Colors.white, title: Text(section)),
        body: ListView.builder(
          padding: const EdgeInsets.all(15), itemCount: readers.length,
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Card(
              color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: const CircleAvatar(radius: 30, backgroundColor: Color(0xFFE5EFE9), child: Icon(Icons.person, color: Color(0xFF145B43), size: 30)),
                title: Text(readers[i].name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                trailing: const Icon(Icons.headphones, color: Color(0xFF145B43)),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => SurahsPage(reader: readers[i]))),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SurahsPage extends StatefulWidget {
  final Reader reader;
  const SurahsPage({super.key, required this.reader});
  @override
  State<SurahsPage> createState() => _SurahsPageState();
}

class _SurahsPageState extends State<SurahsPage> {
  final player = AudioPlayer();
  int playing = -1;
  Future<void> play(int i) async {
    final link = widget.reader.surahs[i][1];
    if (link.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('لسه ما أضفنا تلاوة هنا')));
      return;
    }
    if (playing == i) {
      await player.pause();
      setState(() => playing = -1);
      return;
    }
    try {
      await player.setUrl(link);
      setState(() => playing = i);
      await player.play();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ما اشتغل الصوت، تأكد من النت')));
    }
  }
  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final surahs = widget.reader.surahs;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F7F4),
        appBar: AppBar(backgroundColor: const Color(0xFF145B43), foregroundColor: Colors.white, title: Text(widget.reader.name)),
        body: ListView.builder(
          padding: const EdgeInsets.all(15), itemCount: surahs.length,
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: CircleAvatar(backgroundColor: playing == i ? Colors.green : const Color(0xFFE5EFE9), child: Icon(playing == i ? Icons.pause : Icons.play_arrow, color: playing == i ? Colors.white : const Color(0xFF145B43))),
                title: Text('${i + 1}. ${surahs[i][0]}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                onTap: () => play(i),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
