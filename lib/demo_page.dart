import 'package:flutter/material.dart';
import 'catalog.dart';
import 'source_link.dart';

// Нэг загварын дэлгэц, дасгалын тайлбар болон GitHub эх кодын холбоос.
class DemoPage extends StatelessWidget {
  const DemoPage({super.key, required this.title, required this.child, this.controls = const []});
  final String title;
  final Widget child;
  final List<Widget> controls;
  @override
  Widget build(BuildContext context) {
    final number = int.parse(title.split('.').first);
    final task = tasks[number - 1];
    final file = 'exercise_${number.toString().padLeft(2, '0')}.dart';
    return Scaffold(
      appBar: AppBar(title: Text('Дасгал ${number.toString().padLeft(2, '0')} / 10'),
        actions: [SourceButton(file: file), const SizedBox(width: 12)]),
      body: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 680),
        child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(task.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF17233E))),
            const SizedBox(height: 8),
            Text(task.description, style: const TextStyle(color: Color(0xFF586780), height: 1.5, fontSize: 14)),
            const SizedBox(height: 18),
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFE2E7F0))),
              child: Column(children: [
                Row(children: [Icon(Icons.play_circle_outline, color: task.color, size: 20), const SizedBox(width: 7),
                  const Expanded(child: Text('Туршилтын талбар', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF17233E))))]),
                const SizedBox(height: 12),
                Container(width: double.infinity, constraints: const BoxConstraints(minHeight: 306),
                  decoration: BoxDecoration(color: const Color(0xFFF0F3FA), borderRadius: BorderRadius.circular(15)),
                  child: Center(child: child)),
                const SizedBox(height: 18),
                Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: controls),
                const SizedBox(height: 7),
              ])),
            const SizedBox(height: 18),
            Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E7F0))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Ашигласан виджет, класс', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8), Text(task.api, style: TextStyle(color: task.color, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                OutlinedButton.icon(onPressed: () => openSource(context, file), icon: const Icon(Icons.code_rounded),
                  label: const Text('Эх кодыг GitHub дээр харах')),
              ])),
          ])),
      ))),
    );
  }
}
