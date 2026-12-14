import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise03 extends StatefulWidget {
  const Exercise03({super.key});
  @override
  State<Exercise03> createState() => _Exercise03State();
}
class _Exercise03State extends State<Exercise03> {
  bool day = true;
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '3. Нар ба сар',
    child: Column(children: [
      // Хоёр зураг хооронд 1.2 секундэд аажмаар шилжинэ.
      ClipRRect(borderRadius: BorderRadius.circular(12), child: AnimatedCrossFade(
        firstChild: Image.asset('assets/sun.png', width: 260, height: 180, fit: BoxFit.cover),
        secondChild: Image.asset('assets/moon.png', width: 260, height: 180, fit: BoxFit.cover),
        crossFadeState: day ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        duration: const Duration(milliseconds: 1200),
      )),
      const SizedBox(height: 12), Text(day ? 'Өдөр' : 'Шөнө'),
    ]),
    controls: [ElevatedButton(onPressed: () => setState(() => day = !day),
      child: Text(day ? 'Сар харуулах' : 'Нар харуулах'))],
  );
}
