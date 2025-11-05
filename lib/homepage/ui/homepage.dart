import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:deskopapp/homepage/repo/home_wallpaper_item_repo.dart';
import 'package:deskopapp/utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../widget/home_slider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final wallpaper = HomeWallpaperRepository.categories;
    return Scaffold(
      body: SingleChildScrollView(                          // ✅ entire page scrolls
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kHorizontalPadding,
            vertical: kVerticalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSlidingHeader(),
              SizedBox(height: 50),

              Row(
                children: [
                  Text(
                    "Categories",
                    style: GoogleFonts.poppins(
                      fontSize: kInPageTitle,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "See more",
                    style: GoogleFonts.poppins(
                      fontSize: kSubHeaderTextSize,
                      fontWeight: FontWeight.w400,
                      color: kSubLinkColor,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),

              /// ✅ Grid becomes a child of the scrollable Column
              GridView.builder(
                shrinkWrap: true,                                   // ✅ important
                physics: NeverScrollableScrollPhysics(),            // ✅ remove internal scroll
                itemCount: wallpaper.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: ResponsiveHelper.isDesktop(context)
                      ? 3
                      : ResponsiveHelper.isTablet(context)
                      ? 2
                      : 1,
                  crossAxisSpacing: 20,
                  childAspectRatio: ResponsiveHelper.isDesktop(context)
                      ? 2
                      : ResponsiveHelper.isTablet(context)
                      ? 1
                      : 1,
                  mainAxisSpacing: 23,
                ),
                itemBuilder: (context, index) {
                  final wallpapers = wallpaper[index];
                  return Container(
                    padding: EdgeInsets.only(left: 25, bottom: 18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: AssetImage(wallpapers.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wallpapers.name,
                          style: GoogleFonts.poppins(
                            fontSize: kSubHeaderTextSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          wallpapers.shortDescription,
                          style: GoogleFonts.poppins(
                            fontSize: kRegularFontSize,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                        LiquidGlassLayer(
                          child: LiquidGlass(
                            shape: LiquidRoundedSuperellipse(borderRadius: 15),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: Text(
                                "${wallpapers.numberOfWallpapers} Wallpapers",
                                style: GoogleFonts.poppins(
                                  fontSize: kRegularFontSize,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
