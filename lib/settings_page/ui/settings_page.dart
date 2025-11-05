import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:deskopapp/utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: kHorizontalPadding,
          vertical: kVerticalPadding ,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GradientText(
                      "Settings",
                      style: TextStyle(
                          fontSize: kHeaderTextSize,
                          fontFamily: 'ClashDisplay',
                          fontWeight: FontWeight.w500

                      ),
                      colors: kHeaderTextColor,
                    ),
                    Text(
                      "Customize your Wallpaper Studio experience",
                      style: GoogleFonts.poppins(
                        color: kHeaderSubtitleColor,
                        fontWeight: FontWeight.w400,
                        fontSize: kSubHeaderTextSize,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 40),
            Expanded(
              child: Container(

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: kBorderColor),
                ),
                child: Row(
                  children: [
                  Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 150, top: 110, bottom: 110, right: 150),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Wallpaper Setup",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: kSubHeaderTextSize,
                            ),
                          ),
                          Text(
                            "Configure your wallpaper settings and enable auto-rotation",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                              fontSize: kTinyFontSize,
                            ),
                          ),
                          SizedBox(height: 24),
                          Container(
                            padding: EdgeInsets.all(20),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(color: kBorderColor),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Image Quality",
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: kBorderColor),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: DropdownButton<String>(
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      color: kDropDownTextColor,
                                      fontSize: kTinyFontSize,
                                    ),
                                    isExpanded: true,
                                    underline: SizedBox.shrink(),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_outlined,
                                    ),
                                    value: 'High ( Best Quality)',
                                    items:
                                    <String>[
                                      'High ( Best Quality)',
                                      'Medium',
                                      'Low',
                                    ].map<DropdownMenuItem<String>>((
                                        String value,) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      // do nothing for now
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24),
                          Container(
                            padding: EdgeInsets.all(20),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(color: kBorderColor),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Notifications",
                                      style: GoogleFonts.poppins(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                    // give me a switch widget with collow of yellow
                                    Spacer(),
                                    Switch(
                                      value: true,
                                      activeThumbColor: Colors.white,
                                      activeTrackColor: kYellowColor,
                                      onChanged: (bool value) {
                                        // do nothing for now
                                      },
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Get notified about new wallpapers and updates",
                                  style: GoogleFonts.poppins(
                                    fontSize: kTinyFontSize,
                                    fontWeight: FontWeight.w400,
                                    color: kDropDownTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
                ResponsiveHelper.isDesktop(context) ? Expanded(
                    flex: 1,
                    child: Container(
                        padding: EdgeInsets.only(
                            top: 50, bottom: 50, right: 150),


                        height: double.infinity,
                        child: Image.asset("assets/png/settings-image.png",
                          fit: BoxFit.fitHeight,))) : SizedBox.shrink(),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
