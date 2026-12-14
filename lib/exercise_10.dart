import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise10 extends StatefulWidget {
  const Exercise10({super.key});
  @override
  State<Exercise10> createState() => _Exercise10State();
}
class _Exercise10State extends State<Exercise10> with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  bool loading = true;
  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: const Duration(seconds: 1));
    controller.repeat(); // Нэг бүтэн эргэлтийг тасралтгүй давтана.
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '10. Loading animation',
    child: Column(children: [
      RotationTransition(turns: controller, child: const Icon(Icons.refresh, size: 100, color: Colors.indigo)),
      const SizedBox(height: 16), Text(loading ? 'Ачаалж байна…' : 'Зогссон'),
    ]),
    controls: [ElevatedButton(onPressed: () {
      setState(() => loading = !loading);
      if (loading) { controller.repeat(); } else { controller.stop(); }
    }, child: Text(loading ? 'Зогсоох' : 'Эхлүүлэх'))],
  );
}
