import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise06 extends StatefulWidget {
  const Exercise06({super.key});
  @override
  State<Exercise06> createState() => _Exercise06State();
}
class _Exercise06State extends State<Exercise06> {
  bool large = false;
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '6. AnimatedContainer',
    child: Column(children: [
      SizedBox(height: 260, child: Center(child: AnimatedContainer(
        // Товч дарахад 100×100 болон 250×250 хэмжээний хооронд шилжинэ.
        width: large ? 250 : 100, height: large ? 250 : 100,
        color: Colors.indigo, duration: const Duration(milliseconds: 800), curve: Curves.easeInOut,
      ))),
      Text(large ? '250 × 250' : '100 × 100'),
    ]),
    controls: [ElevatedButton(onPressed: () => setState(() => large = !large),
      child: Text(large ? 'Жижигрүүлэх' : 'Томруулах'))],
  );
}
