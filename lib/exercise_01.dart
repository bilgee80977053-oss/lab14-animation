import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise01 extends StatefulWidget {
  const Exercise01({super.key});
  @override
  State<Exercise01> createState() => _Exercise01State();
}
class _Exercise01State extends State<Exercise01> with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  bool active = false;
  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  void toggle() {
    setState(() => active = !active);
    if (active) { controller.repeat(); } else { controller.reset(); }
  }
  Widget light(Color color, bool on) => Container(
    width: 56, height: 28,
    decoration: BoxDecoration(color: on ? color : Colors.grey.shade700,
      borderRadius: BorderRadius.circular(7),
      boxShadow: on ? [BoxShadow(color: color, blurRadius: 13)] : []),
  );
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '1. Цагдаагийн машины гэрэл',
    child: AnimatedBuilder(animation: controller, builder: (_, __) {
      // Улаан, цэнхэр гэрэл ээлжлэн асна.
      return Column(children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          light(Colors.red, active && controller.value < 0.5),
          const SizedBox(width: 5),
          light(Colors.blue, active && controller.value >= 0.5),
        ]),
        const Icon(Icons.directions_car, size: 145, color: Colors.black87),
        Text(active ? 'Гэрэл асаалттай' : 'Гэрэл унтраалттай'),
      ]);
    }),
    controls: [ElevatedButton(onPressed: toggle, child: Text(active ? 'Унтраах' : 'Асаах'))],
  );
}
