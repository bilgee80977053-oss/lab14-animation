import 'package:flutter/material.dart';
import 'catalog.dart';
import 'source_link.dart';
import 'exercise_01.dart';
import 'exercise_02.dart';
import 'exercise_03.dart';
import 'exercise_04.dart';
import 'exercise_05.dart';
import 'exercise_06.dart';
import 'exercise_07.dart';
import 'exercise_08.dart';
import 'exercise_09.dart';
import 'exercise_10.dart';

void main() => runApp(const Lab14App());

class Lab14App extends StatelessWidget {
  const Lab14App({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF315BE8));
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Motion Lab | LAB 14',
      theme: ThemeData(
        useMaterial3: true, colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF3F5FA),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF3F5FA),
          foregroundColor: Color(0xFF17233E), surfaceTintColor: Colors.transparent),
        elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF315BE8), foregroundColor: Colors.white,
          elevation: 0, minimumSize: const Size(132, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)))),
      ),
      home: const LabHome(),
    );
  }
}

class LabHome extends StatelessWidget {
  const LabHome({super.key});
  static const exercises = <Widget>[Exercise01(), Exercise02(), Exercise03(), Exercise04(),
    Exercise05(), Exercise06(), Exercise07(), Exercise08(), Exercise09(), Exercise10()];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Row(children: [Icon(Icons.motion_photos_on_outlined, color: Color(0xFF315BE8)),
        SizedBox(width: 9), Text('Motion Lab', style: TextStyle(fontWeight: FontWeight.w800))]),
      actions: const [SourceButton(), SizedBox(width: 12)],
    ),
    body: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1040),
      child: LayoutBuilder(builder: (context, constraints) {
        final wide = constraints.maxWidth >= 680;
        return CustomScrollView(slivers: [
          SliverPadding(padding: const EdgeInsets.fromLTRB(16, 10, 16, 0), sliver: SliverToBoxAdapter(child: _HeroPanel())),
          const SliverPadding(padding: EdgeInsets.fromLTRB(20, 26, 20, 12), sliver: SliverToBoxAdapter(child: Row(
            children: [Expanded(child: Text('Дасгалууд', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800))),
              Text('01–10', style: TextStyle(color: Color(0xFF586780), fontWeight: FontWeight.w600))],))),
          SliverPadding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: wide ? 2 : 1,
              mainAxisSpacing: 10, crossAxisSpacing: 12, mainAxisExtent: 130),
            delegate: SliverChildBuilderDelegate((context, index) => _TaskCard(index: index, onTap: () =>
              Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => exercises[index]))), childCount: tasks.length),
          )),
          const SliverPadding(padding: EdgeInsets.fromLTRB(20, 8, 20, 28), sliver: SliverToBoxAdapter(child: Text(
            'F.CSM317 · Мобайл программчлал  /  Dart + Flutter', textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF586780), fontSize: 12)))),
        ]);
      }),
    ))),
  );
}

class _HeroPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),
      gradient: const LinearGradient(colors: [Color(0xFF14254C), Color(0xFF315BE8)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('F.CSM317  /  LAB 14', style: TextStyle(color: Color(0xFFBFCFFF), letterSpacing: 1.1, fontSize: 12, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      const Text('Хөдөлгөөнт\nдүрслэлийн лаборатори', style: TextStyle(color: Colors.white, fontSize: 27, height: 1.18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 10),
      const Text('Flutter-ийн хөдөлгөөнт дүрслэлийг 10 дасгалаар туршиж, ашигласан кодтой танилцана.',
        style: TextStyle(color: Color(0xFFE1E8FF), fontSize: 14, height: 1.5)),
      const SizedBox(height: 18),
      Wrap(spacing: 10, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
        const Text('10 ДАСГАЛ  ·  DART', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
        OutlinedButton.icon(onPressed: () => openSource(context), icon: const Icon(Icons.code_rounded),
          label: const Text('GitHub эх код'), style: OutlinedButton.styleFrom(foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFFBFCFFF)), minimumSize: const Size(48, 46))),
      ]),
    ]),
  );
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.index, required this.onTap});
  final int index;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final task = tasks[index];
    return Material(color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: Color(0xFFE2E7F0))), clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: Padding(padding: const EdgeInsets.all(13), child: Row(children: [
        Container(width: 52, height: 52, decoration: BoxDecoration(color: task.color.withValues(alpha: .10),
          borderRadius: BorderRadius.circular(15)), child: Icon(task.icon, color: task.color, size: 27)),
        const SizedBox(width: 12),
        Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('ДАСГАЛ ${ (index + 1).toString().padLeft(2, '0') }', style: TextStyle(color: task.color, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: .7)),
          const SizedBox(height: 4),
          Text(task.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: Color(0xFF17233E))),
          const SizedBox(height: 3),
          Text(task.api, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: Color(0xFF586780))),
        ])),
        const SizedBox(width: 5), const Icon(Icons.chevron_right, color: Color(0xFF586780)),
      ]))),
    );
  }
}
