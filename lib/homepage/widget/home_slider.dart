import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../constants/color_constants.dart';
import '../../constants/dimenstions.dart';

class AutoSlidingHeader extends StatefulWidget {
  const AutoSlidingHeader({super.key});

  @override
  State<AutoSlidingHeader> createState() => _AutoSlidingHeaderState();
}

class _AutoSlidingHeaderState extends State<AutoSlidingHeader> {
  late PageController _pageController;
  int currentPage = 0;

  final List<Widget> slides = [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GradientText(
          "Discover Beautiful Wallpapers",
          style: TextStyle(
            fontSize: kHeaderTextSize,
            fontFamily: 'ClashDisplay',
            fontWeight: FontWeight.w500,
          ),
          colors: kHeaderTextColor,
        ),
        Text(
          "Discover curated collections of stunning wallpapers. Browse by \ncategory, preview in full-screen, and set your favorites.",
          style: GoogleFonts.poppins(
            color: kHeaderSubtitleColor,
            fontWeight: FontWeight.w400,
            fontSize: kSubHeaderTextSize,
          ),
        ),
      ],
    ),

    // ✅ Blue Container Slide
    Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
              right: 20,
              bottom: 20,
              child: Row(
            children: [
              Container(

              padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kTabActiveButtonColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: SvgPicture.asset("assets/svg/iconamoon_share-2-fill.svg"),
      ),
              const SizedBox(width: 5),
  Container(

  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
  color: kTabActiveButtonColor,
  borderRadius: BorderRadius.circular(12),
  ),
  child: SvgPicture.asset("assets/svg/uil_setting.svg"),
  )
            ],
          )),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
             children: [
              Container(
                width: 120,
                height: 250,
                decoration: BoxDecoration(
                   border: Border.all(color: kBorderColor, width: 2),
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: AssetImage('assets/png/category-image1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 16,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GradientText(
                    "Your Active Wallpaper",
                    style: TextStyle(
                      fontFamily: 'ClashDisplay',
                      fontSize: kHeaderTextSize,
                      fontWeight: FontWeight.w500,
                    ),
                    colors: kHeaderTextColor,
                  ),
                  Text(
                    "This is currently set as your active background",
                    style: GoogleFonts.poppins(
                      fontSize: k20TextSize,
                      fontWeight: FontWeight.w400,
                      color: kTabInactiveButtonTextColor,
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                              Text('Category ', style: GoogleFonts.poppins(
                                fontSize: kRegularFontSize,
                                fontWeight: FontWeight.w500,
                                color: kTabInactiveButtonTextColor,
                              ),),
                              Text("- Nature", style: GoogleFonts.poppins(
                                fontSize: kRegularFontSize,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),),

                            ],
                          ),
                          SizedBox(height: 5,),
                          Row(
                            children: [
                              Text('Category ', style: GoogleFonts.poppins(
                                fontSize: kRegularFontSize,
                                fontWeight: FontWeight.w500,
                                color: kTabInactiveButtonTextColor,
                              ),),
                              Text("- Nature", style: GoogleFonts.poppins(
                                fontSize: kRegularFontSize,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),)
                            ],
                          ),
                        ],
                      ),



                    ],
                  ),


                ],
              ),
            ],
          ),
        ],
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    Timer.periodic(Duration(seconds: 3), (timer) {
      if (!mounted) return;

      currentPage = (currentPage + 1) % slides.length;
      _pageController.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 250,
      child: PageView(
        controller: _pageController,
        children: slides,
        physics: NeverScrollableScrollPhysics(), // ✅ user cannot swipe manually
      ),
    );
  }
}
