import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise02 extends StatefulWidget {
  const Exercise02({super.key});
  @override
  State<Exercise02> createState() => _Exercise02State();
}
class _Exercise02State extends State<Exercise02> {
  bool on = false;
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '2. Ширээний гэрэл',
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      width: 260, height: 220,
      decoration: BoxDecoration(color: on ? Colors.amber.shade100 : Colors.blueGrey.shade900,
        borderRadius: BorderRadius.circular(16)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        // Гэрэл асахад өнгө болон гэрэлтэлт аажмаар өөрчлөгдөнө.
        AnimatedContainer(duration: const Duration(milliseconds: 600),
          decoration: BoxDecoration(shape: BoxShape.circle,
            boxShadow: on ? [const BoxShadow(color: Colors.amber, blurRadius: 40, spreadRadius: 12)] : []),
          child: Icon(Icons.lightbulb, size: 70, color: on ? Colors.amber : Colors.grey)),
        Container(width: 10, height: 65, color: Colors.grey.shade600),
        Container(width: 105, height: 12, color: Colors.grey.shade600),
      ]),
    ),
    controls: [ElevatedButton(onPressed: () => setState(() => on = !on),
      child: Text(on ? 'Гэрэл унтраах' : 'Гэрэл асаах'))],
  );
}
