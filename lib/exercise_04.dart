import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise04 extends StatefulWidget {
  const Exercise04({super.key});
  @override
  State<Exercise04> createState() => _Exercise04State();
}
class _Exercise04State extends State<Exercise04> with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> scale;
  bool active = true;
  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 550));
    // Зүрхний хэмжээ 1.0-ээс 1.2 дахин томроод буцна.
    scale = Tween<double>(begin: 1.0, end: 1.2).chain(CurveTween(curve: Curves.easeInOut)).animate(controller);
    controller.repeat(reverse: true);
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '4. Зүрхний цохилт',
    controls: [ElevatedButton(onPressed: () {
      setState(() => active = !active);
      if (active) { controller.repeat(reverse: true); } else { controller.stop(); }
    }, child: Text(active ? 'Зогсоох' : 'Эхлүүлэх'))],
    child: SizedBox(height: 190, child: Center(child: ScaleTransition(scale: scale,
      child: const Icon(Icons.favorite, size: 140, color: Colors.red)))),
  );
}
