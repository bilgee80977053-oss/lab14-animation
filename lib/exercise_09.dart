import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise09 extends StatefulWidget {
  const Exercise09({super.key});
  @override
  State<Exercise09> createState() => _Exercise09State();
}
class _Exercise09State extends State<Exercise09> with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final CurvedAnimation curved;
  late final Animation<double> position;
  @override
  void initState() {
    super.initState();
    // Controller: хөдөлгөөний хугацаа, чиглэлийг удирдана.
    controller = AnimationController(vsync: this, duration: const Duration(seconds: 1));
    // Curve: эхлэл, төгсгөлд хурд аажмаар өөрчлөгдөнө.
    curved = CurvedAnimation(parent: controller, curve: Curves.easeInOut);
    // Tween: зүүн (0) болон баруун (1) байрлалын завсрын утгыг тооцно.
    position = Tween<double>(begin: 0, end: 1).animate(curved);
  }
  @override
  void dispose() { curved.dispose(); controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '9. Controller + Tween + Curve',
    child: SizedBox(width: 420, height: 150, child: LayoutBuilder(builder: (context, box) {
      return AnimatedBuilder(animation: position, builder: (_, __) => Stack(children: [
        const Center(child: Divider()),
        Positioned(left: position.value * (box.maxWidth - 52).clamp(0.0, double.infinity).toDouble(), top: 49,
          child: const Icon(Icons.sports_soccer, size: 52, color: Colors.black87)),
      ]));
    })),
    controls: [
      ElevatedButton(onPressed: () => controller.forward(), child: const Text('Урагш')),
      ElevatedButton(onPressed: () => controller.reverse(), child: const Text('Буцаах')),
    ],
  );
}
