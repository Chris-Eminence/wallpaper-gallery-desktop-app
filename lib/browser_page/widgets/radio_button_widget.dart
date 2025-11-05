import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DisplayModeSelector extends StatefulWidget {
  const DisplayModeSelector({super.key});

  @override
  State<DisplayModeSelector> createState() => _DisplayModeSelectorState();
}

class _DisplayModeSelectorState extends State<DisplayModeSelector> {
  String selectedMode = 'Fit';

  final List<Map<String, String>> displayModes = [
    {
      'title': 'Fit',
      'subtitle': 'Scale to fit without cropping',
    },
    {
      'title': 'Fill',
      'subtitle': 'Scale to fill the entire screen',
    },
    {
      'title': 'Stretch',
      'subtitle': 'Stretch to fill the screen',
    },
    {
      'title': 'Tile',
      'subtitle': 'Repeat the image to fill the screen',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Display mode',
          style: GoogleFonts.poppins(
            fontSize: k20TextSize,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        ...displayModes.map((mode) {
          final isSelected = selectedMode == mode['title'];
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedMode = mode['title']!;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: kBorderColor,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  // Custom radio circle
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.orange : Colors.grey.shade400,
                        width: 1,
                      ),
                    ),
                    child: isSelected
                        ? Center(
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  // Text section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mode['title']!,
                        style: GoogleFonts.poppins(
                          fontSize: kRegularFontSize,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mode['subtitle']!,
                        style: GoogleFonts.poppins(
                          fontSize: kTinyFontSize,
                          fontWeight: FontWeight.w400,
                          color: kDropDownTextColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
