import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise08 extends StatefulWidget {
  const Exercise08({super.key});
  @override
  State<Exercise08> createState() => _Exercise08State();
}
class _Exercise08State extends State<Exercise08> {
  bool right = false;
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '8. AnimatedPositioned',
    child: SizedBox(width: 420, height: 150, child: LayoutBuilder(builder: (context, box) {
      return Stack(children: [
        const Center(child: Divider()),
        // AnimatedPositioned нь Stack дотор байрлалыг аажмаар өөрчилнө.
        AnimatedPositioned(left: right ? (box.maxWidth - 56).clamp(0.0, double.infinity).toDouble() : 0.0, top: 47,
          duration: const Duration(seconds: 1), curve: Curves.easeInOut,
          child: const Icon(Icons.directions_run, size: 56, color: Colors.indigo)),
      ]);
    })),
    controls: [ElevatedButton(onPressed: () => setState(() => right = !right),
      child: Text(right ? 'Зүүн тийш' : 'Баруун тийш'))],
  );
}
