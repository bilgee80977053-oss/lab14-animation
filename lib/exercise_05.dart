import 'package:flutter/material.dart';
import 'demo_page.dart';
import 'package:flutter_animate/flutter_animate.dart';


class Exercise05 extends StatefulWidget {
  const Exercise05({super.key});
  @override
  State<Exercise05> createState() => _Exercise05State();
}
class _Exercise05State extends State<Exercise05> {
  bool active = true;
  Widget animatedText(String text) {
    final child = Text(text, textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold));
    if (!active) return child;
    // Animate: widget-д хөдөлгөөнт эффект нэмдэг класс.
    return Animate(
      child: child, // child: хөдөлгөөнд оруулах Text widget.
      onPlay: (controller) => controller.repeat(reverse: true), // давтаж тоглуулах.
      effects: const [ // effects: хэрэгжүүлэх эффектүүдийн жагсаалт.
        FadeEffect(begin: 0.15, end: 1.0, // begin, end: харагдах байдлын эхлэл, төгсгөлийн утга.
          duration: Duration(milliseconds: 900)), // duration: үргэлжлэх хугацаа.
        SlideEffect(begin: Offset(-0.12, 0), end: Offset(0.12, 0),
          duration: Duration(milliseconds: 900), curve: Curves.easeInOut), // curve: хурдны өөрчлөлт.
      ],
    );
  }
  @override
  Widget build(BuildContext context) => DemoPage(
    title: '5. Animation widget',
    child: Column(children: [animatedText('Сайн байна уу?'),
      const SizedBox(height: 20), animatedText('Flutter Animation')]),
    controls: [ElevatedButton(onPressed: () => setState(() => active = !active),
      child: Text(active ? 'Зогсоох' : 'Эхлүүлэх'))],
  );
}
