import 'package:deskopapp/browser_page/widgets/advance_check_box.dart';
import 'package:deskopapp/browser_page/widgets/radio_button_widget.dart';
import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RightSidePanel extends StatelessWidget {
  const RightSidePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: screenWidth * 0.5, // Fixed panel width
          height: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(-4, 0),
              ),
            ],
          ),
          // 👇 Added scrollable area here
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(40),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Wallpapers Setup",
                    style: GoogleFonts.poppins(
                      fontSize: kSubHeaderTextSize,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Configure your wallpaper settings and enable auto-rotation",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: kTinyFontSize,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 26),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: kBorderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Activate Wallpaper",
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: kGreenCheckShadeColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle,
                                      color: kGreenCheckColor),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Active",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: kGreenCheckColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Set the selected wallpaper as your \ndesktop background",
                          style: GoogleFonts.poppins(
                            fontSize: kTinyFontSize,
                            fontWeight: FontWeight.w400,
                            color: kDropDownTextColor,
                          ),
                        ),
                        const SizedBox(height: 20),


                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  const DisplayModeSelector(),
                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: kBorderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Auto-Rotation",
                              style: GoogleFonts.poppins(
                                fontSize: kRegularFontSize,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            const Spacer(),
                            Switch(
                              value: true,
                              activeThumbColor: Colors.white,
                              activeTrackColor: kYellowColor,
                              onChanged: (bool value) {
                                // Handle toggle
                              },
                            ),
                          ],
                        ),
                        Text(
                          "Automatically change your wallpaper at regular intervals",
                          style: GoogleFonts.poppins(
                            fontSize: kTinyFontSize,
                            fontWeight: FontWeight.w400,
                            color: kDropDownTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const AdvanceSettingsSelector(),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 200,
                        padding: EdgeInsets.symmetric(
                            vertical: 12),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: kBorderColor),
                            color: kTabActiveButtonColor
                        ),
                        child: Text("Cancel",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontSize: kRegularFontSize,
                              fontWeight: FontWeight.w500,
                              color: kTabInactiveButtonTextColor
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Container(
                        width: 200,
                        padding: EdgeInsets.symmetric(
                            vertical: 12),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: kYellowColor),
                            color: kYellowColor
                        ),
                        child: Text("Save settings",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontSize: kRegularFontSize,
                              color: Colors.white
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
