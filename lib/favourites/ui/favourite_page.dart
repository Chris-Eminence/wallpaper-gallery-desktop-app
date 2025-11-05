import 'package:deskopapp/browser_page/ui/browse_page.dart';
import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:deskopapp/favourites/repo/favorite_repo.dart';
import 'package:deskopapp/utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesRepository.getFavorites();

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: kHorizontalPadding,
          vertical: kVerticalPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GradientText(
                        "Saved Wallpapers",
                        style: TextStyle(
                          fontSize: kHeaderTextSize,
                          fontFamily: 'ClashDisplay',
                          fontWeight: FontWeight.w500,
                        ),
                        colors: kHeaderTextColor,
                      ),
                      Text(
                        "Your saved wallpapers collection",
                        style: GoogleFonts.poppins(
                          color: kHeaderSubtitleColor,
                          fontWeight: FontWeight.w400,
                          fontSize: kSubHeaderTextSize,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 50),
            favorites.isEmpty
                ? Center(
                  child: Column(
                                 mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 12,
                      children: [
                        SizedBox(height: 100),
                        SvgPicture.asset('assets/svg/empty.svg'),
                        SizedBox(height: 30,),

                        Text(
                          'No Saved Wallpapers',
                          style: GoogleFonts.poppins(
                            fontSize: kSubHeaderTextSize,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF575757),
                          ),
                        ),
                        Text(
                          'Start saving your favorite wallpapers to see them here',
                          style: GoogleFonts.poppins(
                            fontSize: kTinyFontSize,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF575757),
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => BrowsePage()),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              color: kYellowColor,


                              ),
                            child: Text('Browse Wallpapers', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.white, fontSize: kTinyFontSize),),
                            ),
                          ),

                      ],
                    ),
                )
                : Expanded(
                    child: GridView.builder(
                      itemCount: favorites.length, // number of boxes
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: ResponsiveHelper.isDesktop(context)
                            ? 6
                            : ResponsiveHelper.isTablet(context)
                            ? 3
                            : 2, // 3 per row
                        crossAxisSpacing: 20,
                        childAspectRatio: 0.8,
                        mainAxisSpacing: 23,
                        // childAspectRatio: 1, // makes them square
                      ),
                      itemBuilder: (context, index) {
                        final fav = favorites[index];
                        return Container(
                          padding: EdgeInsets.only(left: 25, bottom: 18),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            image: DecorationImage(
                              image: AssetImage(fav.previewImage),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 8,
                                right: 8,
                                child: CircleAvatar(
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.favorite,
                                    color: kYellowColor,
                                  ),
                                ),
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    fav.name,
                                    style: GoogleFonts.poppins(
                                      fontSize: kSubHeaderTextSize,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),

                                  LiquidGlassLayer(
                                    // 3. Add your LiquidGlass widgets here
                                    child: LiquidGlass(
                                      shape: LiquidRoundedSuperellipse(
                                        borderRadius: 15,
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        child: Text(
                                          fav.category,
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
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
