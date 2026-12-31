import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
void main() => runApp(const MyApp());
class Reader {
  final String name, section;
  final List<List<String>> surahs;
  const Reader(this.name, this.section, this.surahs);
}
const base = 'https://github.com/moha13446/quran-app/releases/download/v1/';
const readers = [
  Reader('\u0627\u0644\u0634\u064a\u062e \u062d\u0633\u0627\u0646 \u0627\u0644\u062d\u062f\u064a\u062f\u064a', '\u062f\u0627\u0631 \u0627\u0644\u062d\u062f\u064a\u062b \u0627\u0644\u0633\u0644\u0641\u064a\u0629 \u0628\u0627\u0644\u0641\u064a\u0648\u0634', [
    ['\u0633\u0648\u0631\u0629 \u0627\u0644\u0628\u0642\u0631\u0629', '${base}AUD-20241027-WA0030.opus'],
    ['\u0633\u0648\u0631\u0629 \u0627\u0644\u062a\u0648\u0628\u0629', '${base}AUD-20241027-WA0032.opus'],
    ['\u0633\u0648\u0631\u0629 \u0647\u0648\u062f - \u0627\u0644\u062c\u0632\u0621 \u0627\u0644\u0623\u0648\u0644', '${base}AUD-20241027-WA0033.opus'],
    ['\u0633\u0648\u0631\u0629 \u0647\u0648\u062f - \u0627\u0644\u062c\u0632\u0621 \u0627\u0644\u062b\u0627\u0646\u064a', '${base}AUD-20241027-WA0034.opus'],
  ]),
  Reader('\u0627\u0644\u0634\u064a\u062e \u0634\u0631\u064a\u0641 \u0627\u0644\u0631\u062f\u0641\u0627\u0646\u064a', '\u062f\u0627\u0631 \u0627\u0644\u062d\u062f\u064a\u062b \u0627\u0644\u0633\u0644\u0641\u064a\u0629 \u0628\u0627\u0644\u0641\u064a\u0648\u0634', [
    ['\u0633\u0648\u0631\u0629 \u0627\u0644\u0628\u0642\u0631\u0629', '${base}AUD-20241027-WA0029.opus'],
    ['\u0633\u0648\u0631\u0629 \u0627\u0644\u0623\u0646\u0639\u0627\u0645', '${base}AUD-20241027-WA0031.opus'],
  ]),
  Reader('\u0627\u0644\u0634\u064a\u062e \u0635\u062f\u064a\u0642 \u0627\u0644\u0634\u0645\u064a\u0631\u064a', '\u062f\u0627\u0631 \u0627\u0644\u062d\u062f\u064a\u062b \u0627\u0644\u0633\u0644\u0641\u064a\u0629 \u0628\u0627\u0644\u0641\u064a\u0648\u0634', [
    ['\u0633\u0648\u0631\u0629 \u0627\u0644\u0634\u0639\u0631\u0627\u0621', '${base}AUD-20241027-WA0028.opus'],
  ]),
  Reader('\u0627\u0644\u0634\u064a\u062e \u0639\u0628\u062f\u0627\u0644\u0644\u0647 \u0627\u0644\u064a\u0647\u0631\u064a', '\u062f\u0627\u0631 \u0627\u0644\u062d\u062f\u064a\u062b \u0627\u0644\u0633\u0644\u0641\u064a\u0629 \u0628\u0627\u0644\u0641\u064a\u0648\u0634', [
    ['\u0633\u0648\u0631\u0629 \u0627\u0644\u062d\u062c', '${base}AUD-20241027-WA0027.opus'],
  ]),
];
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const Home(),
        builder: (c, w) => Directionality(textDirection: TextDirection.rtl, child: w!),
      );
}
class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}
class _HomeState extends State<Home> {
  final player = AudioPlayer();
  String? current;
  final downloaded = <String>{};
  final downloading = <String>{};
  @override
  void initState() { super.initState(); checkDownloaded(); }
  Future<File> localFile(String url) async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/${url.split('/').last}');
  }
  Future<void> checkDownloaded() async {
    for (final r in readers) {
      for (final s in r.surahs) {
        if (await (await localFile(s[1])).exists()) downloaded.add(s[1]);
      }
    }
    if (mounted) setState(() {});
  }
  Future<void> download(String url) async {
    setState(() => downloading.add(url));
    try {
      final res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        await (await localFile(url)).writeAsBytes(res.bodyBytes);
        downloaded.add(url);
      }
    } catch (_) {}
    setState(() => downloading.remove(url));
  }
  Future<void> play(String url) async {
    if (current == url && player.playing) {
      await player.pause();
    } else if (current == url) {
      await player.play();
    } else {
      setState(() => current = url);
      final f = await localFile(url);
      if (await f.exists()) { await player.setFilePath(f.path); }
      else { await player.setUrl(url); }
      await player.play();
    }
    setState(() {});
  }
  @override
  void dispose() { player.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('\u062a\u0644\u0627\u0648\u0627\u062a \u0627\u0644\u0645\u0634\u0627\u064a\u062e'), backgroundColor: Colors.green.shade800, foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: readers.length,
        itemBuilder: (c, i) {
          final r = readers[i];
          return ExpansionTile(
            title: Text(r.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            subtitle: Text(r.section),
            children: r.surahs.map((s) {
              final isCurrent = current == s[1];
              return Column(children: [
                ListTile(
                  title: Text(s[0], style: TextStyle(color: isCurrent ? Colors.red : Colors.black, fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal)),
                  leading: IconButton(
                    icon: Icon(isCurrent && player.playing ? Icons.pause_circle : Icons.play_circle, color: isCurrent ? Colors.red : Colors.green, size: 36),
                    onPressed: () => play(s[1]),
                  ),
                  trailing: downloading.contains(s[1])
                      ? const CircularProgressIndicator()
                      : IconButton(
                          icon: Icon(downloaded.contains(s[1]) ? Icons.check_circle : Icons.download, color: downloaded.contains(s[1]) ? Colors.green : Colors.grey),
                          onPressed: downloaded.contains(s[1]) ? null : () => download(s[1]),
                        ),
                  onTap: () => play(s[1]),
                ),
                if (isCurrent)
                  StreamBuilder<Duration>(
                    stream: player.positionStream,
                    builder: (c, snap) {
                      final pos = snap.data ?? Duration.zero;
                      final dur = player.duration ?? Duration.zero;
                      return Slider(
                        activeColor: Colors.red,
                        value: dur.inSeconds == 0 ? 0 : pos.inSeconds.clamp(0, dur.inSeconds).toDouble(),
                        max: dur.inSeconds == 0 ? 1 : dur.inSeconds.toDouble(),
                        onChanged: (v) => player.seek(Duration(seconds: v.toInt())),
                      );
                    },
                  ),
              ]);
            }).toList(),
          );
        },
      ),
    );
  }
}
