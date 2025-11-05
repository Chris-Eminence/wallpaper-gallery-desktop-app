import 'package:deskopapp/category_details_page/ui/category_details_page.dart';
import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:deskopapp/homepage/repo/home_wallpaper_item_repo.dart';
import 'package:deskopapp/utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class BrowsePage extends StatefulWidget {
  const BrowsePage({super.key});

  @override
  State<BrowsePage> createState() => _BrowsePageState();
}

class _BrowsePageState extends State<BrowsePage> {
  bool isGridView = true;

  @override
  Widget build(BuildContext context) {
    final wallpaper = HomeWallpaperRepository.categories;

    return Scaffold(
      backgroundColor: kScaffoldBackgroundColor,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: kHorizontalPadding,
          vertical: kVerticalPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GradientText(
              "Browse Categories",
              style: TextStyle(
                fontSize: kHeaderTextSize,
                fontFamily: 'ClashDisplay',
                fontWeight: FontWeight.w500,
              ),
              colors: kHeaderTextColor,
            ),

            Row(
              children: [
                Text(
                  "Explore our curated collections of stunning wallpapers",
                  style: GoogleFonts.poppins(
                    color: kHeaderSubtitleColor,
                    fontWeight: FontWeight.w400,
                    fontSize: kSubHeaderTextSize,
                  ),
                ),
                Spacer(),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() => isGridView = true);
                      },
                      child: SvgPicture.asset(
                        isGridView
                            ? "assets/svg/grid-icon.svg" // ACTIVE icon (dummy)
                            : "assets/svg/inactive-grid-icon.svg",
                        // INACTIVE icon (dummy)
                        width: 22,
                      ),
                    ),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () {
                        setState(() => isGridView = false);
                      },
                      child: SvgPicture.asset(
                        isGridView
                            ? "assets/svg/list-icon.svg" // INACTIVE icon (dummy)
                            : "assets/svg/list-icon-active.svg",
                        // ACTIVE icon (dummy)
                        width: 22,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 50),

            Expanded(
              child: isGridView
                  ? GridView.builder(
                      itemCount: wallpaper.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: ResponsiveHelper.isDesktop(context)
                            ? 3
                            : ResponsiveHelper.isTablet(context)
                            ? 2
                            : 1,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 23,
                        childAspectRatio: ResponsiveHelper.isDesktop(context)
                            ? 2
                            : ResponsiveHelper.isTablet(context)
                            ? 1
                            : 1,
                      ),
                      itemBuilder: (context, index) {
                        final wallpapers = wallpaper[index];
                        return _buildGridCard(wallpapers);
                      },
                    )
                  : ListView.separated(
                      itemCount: wallpaper.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 20),
                      itemBuilder: (context, index) {
                        final wallpapers = wallpaper[index];
                        return _buildListCard(wallpapers);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridCard(wallpapers) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CategoryDetailsPage()),
        );
      },
      child: Container(
        padding: EdgeInsets.only(left: 25, bottom: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(wallpapers.image),
            fit: BoxFit.cover,
          ),
        ),
        child: _buildWallpaperInfo(wallpapers),
      ),
    );
  }

  Widget _buildListCard(wallpapers) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CategoryDetailsPage()),
        );
      },
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 340,
                height: 170,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage(wallpapers.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    wallpapers.name,
                    style: GoogleFonts.poppins(
                      fontSize: k30TextSize,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    wallpapers.shortDescription,
                    style: GoogleFonts.poppins(
                      fontSize: kRegularFontSize,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: kTabActiveButtonColor,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: kBorderColor)
                    ),
                    child: Text(
                      "${wallpapers.numberOfWallpapers} Wallpapers",
                      style: GoogleFonts.poppins(
                        fontSize: kTinyFontSize,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          Divider()
        ],
      ),
    );
  }

  Widget _buildWallpaperInfo(wallpapers) {
    return Column(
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
    );
  }
}
