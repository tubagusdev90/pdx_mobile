import 'package:flutter/material.dart';
import '../styles/colors.dart';

class IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  const IconText({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: poscoBlue,),
        Text(text, style: TextStyle(color: poscoBlue, fontWeight: FontWeight.bold),),
      ],
    );
  }
}
