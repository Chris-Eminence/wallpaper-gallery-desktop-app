import 'package:deskopapp/constants/dimenstions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FadingDescriptionText extends StatelessWidget {
  final String text;

  const FadingDescriptionText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
       child: Stack(
        children: [
          // 👇 Main text
          Text(
            text,
            maxLines: 5,
            overflow: TextOverflow.fade,
            style: GoogleFonts.poppins(
              fontSize: kTinyFontSize,
              height: 1.5,
              color: Colors.black.withOpacity(0.8),
            ),
          ),

          // 👇 Fading effect overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
             child: Container(
               decoration: BoxDecoration(
                 gradient: LinearGradient(
                   begin: Alignment.topCenter,
                   end: Alignment.bottomCenter,
                   colors: [
                     Colors.white.withOpacity(0.0),
                     Colors.white.withOpacity(0.9),
                     Colors.white,
                   ],
                 ),
               ),
             ),
          ),
        ],
      ),
    );
  }
}
