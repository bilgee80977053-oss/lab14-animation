import 'package:flutter/material.dart';

class LabTask {
  const LabTask(this.title, this.api, this.description, this.icon, this.color);
  final String title, api, description;
  final IconData icon;
  final Color color;
}

const tasks = <LabTask>[
  LabTask('Цагдаагийн машины гэрэл', 'AnimationController', 'Улаан, цэнхэр гэрлийг ээлжлэн асааж, давталтыг удирдана.', Icons.local_police_outlined, Color(0xFF315BE8)),
  LabTask('Ширээний гэрэл', 'AnimatedContainer', 'Гэрлийг асаах, унтраах үед өнгө болон гэрэлтүүлгийг аажмаар өөрчилнө.', Icons.lightbulb_outline, Color(0xFFAE7009)),
  LabTask('Нар ба сар', 'AnimatedCrossFade', 'Нар, сарны зургийг аажмаар сольж харуулна.', Icons.nights_stay_outlined, Color(0xFF6A50C2)),
  LabTask('Зүрхний цохилт', 'ScaleTransition', 'Зүрхний хэмжээг давтамжтай томруулж, жижигрүүлнэ.', Icons.favorite_border, Color(0xFFB73D61)),
  LabTask('Текстийн хөдөлгөөн', 'Animate · FadeEffect · SlideEffect', 'Текстийн харагдах байдал болон байрлалыг өөрчилнө.', Icons.text_fields, Color(0xFF087B83)),
  LabTask('Дөрвөлжний хэмжээ', 'AnimatedContainer', '100 × 100 хэмжээнээс 250 × 250 хэмжээ рүү шилжинэ.', Icons.aspect_ratio, Color(0xFF315BE8)),
  LabTask('Зургийн харагдах байдал', 'AnimatedOpacity', 'Зургийг аажмаар бүдгэрүүлж, алга болгоно. Дахин дарвал зураг сэргэнэ.', Icons.visibility_outlined, Color(0xFF087B83)),
  LabTask('Дүрсний байрлал', 'AnimatedPositioned', 'Stack дотор дүрсийг зүүнээс баруун тийш хөдөлгөнө.', Icons.swap_horiz, Color(0xFF6A50C2)),
  LabTask('Бөмбөгийн хөдөлгөөн', 'AnimationController · Tween · CurvedAnimation', 'Бөмбөгийг урагш хөдөлгөж, reverse() ашиглан буцаана.', Icons.sports_soccer, Color(0xFF267653)),
  LabTask('Ачааллын хөдөлгөөнт дүрслэл', 'RotationTransition · repeat()', 'Дүрсийг тасралтгүй эргүүлж, эхлүүлэх болон зогсоох боломжтой.', Icons.sync, Color(0xFF315BE8)),
];
