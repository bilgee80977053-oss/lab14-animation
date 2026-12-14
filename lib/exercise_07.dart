import 'package:flutter/material.dart';
import 'demo_page.dart';


class Exercise07 extends StatefulWidget {
  const Exercise07({super.key});
  @override
  State<Exercise07> createState() => _Exercise07State();
}
class _Exercise07State extends State<Exercise07> {
  bool visible = true;
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '7. AnimatedOpacity',
    child: AnimatedOpacity(
      // 1.0: бүрэн харагдана. 0.0: бүрэн алга болно.
      opacity: visible ? 1.0 : 0.0,
      duration: const Duration(seconds: 1),
      child: Image.asset('assets/landscape.png', width: 260, height: 180, fit: BoxFit.cover),
    ),
    controls: [ElevatedButton(onPressed: () => setState(() => visible = !visible),
      child: Text(visible ? 'Зураг нуух' : 'Зураг харуулах'))],
  );
}
