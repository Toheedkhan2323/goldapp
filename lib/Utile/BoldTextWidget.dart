import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Boldtextwidget extends StatelessWidget {
  final String text;
  final double fontSized;
  final FontWeight fontWeight;
  final Color color;
  const Boldtextwidget({super.key,
    required this.text,  this.fontSized=12,
    this.fontWeight=FontWeight.bold,
    this.color=Colors.black

  });

  @override
  Widget build(BuildContext context) {
    return Text(text,style: GoogleFonts.poppins(
        fontSize: fontSized,fontWeight: fontWeight,
        color: color
    ),);
  }
}
