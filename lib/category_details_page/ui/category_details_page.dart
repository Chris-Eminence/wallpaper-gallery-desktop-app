import 'package:deskopapp/browser_page/widgets/fading_description_text.dart';
import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:deskopapp/utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../../browser_page/widgets/settins_panel.dart';
import '../../favourites/repo/favorite_repo.dart';
import '../repo/wallpaper_item_repo.dart';

class CategoryDetailsPage extends StatefulWidget {
  const CategoryDetailsPage({super.key});

  @override
  State<CategoryDetailsPage> createState() => _CategoryDetailsPageState();
}

class _CategoryDetailsPageState extends State<CategoryDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final wallpaperItems = CategoryDetailsWallpaperRepository.wallpaperItems; // Placeholder for wallpaper data
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: kHorizontalPadding,
          vertical: kVerticalPadding,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kScaffoldBackgroundColor, Colors.white, Colors.white],
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👈 Left side grid
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Row(
                                children: [
                                  Icon(Icons.arrow_back_rounded),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Back to Categories',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: k20TextSize,
                                      color: Color(0xFF979797),
                                    ),
                                  ),
                                ],
                              ),
                            ),                  const SizedBox(height: 50),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    "Nature",
                                    style: TextStyle(
                                      fontFamily: 'ClashDisplay',
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 48,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      "assets/svg/grid-icon.svg",
                                    ),
                                    const SizedBox(width: 5),
                                    SvgPicture.asset(
                                      "assets/svg/list-icon.svg",
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // 👇 Grid always visible
                  Expanded(
                    child: GridView.builder(
                      itemCount: wallpaperItems.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: ResponsiveHelper.isDesktop(context)
                            ? 3
                            : ResponsiveHelper.isTablet(context)
                            ? 2
                            : 1,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20   ,
                        childAspectRatio: ResponsiveHelper.isDesktop(context)
                            ? 0.75
                            : ResponsiveHelper.isTablet(context)
                            ? 1.1
                            : 1,
                      ),
                      itemBuilder: (context, index) {
                        final items = wallpaperItems[index];
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.only(left: 25, bottom: 18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            image:  DecorationImage(
                              image: AssetImage(items.previewImage),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                right: 10,
                                top: 10,
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      // items.favorite = !items.favourite;
                                      FavoritesRepository.toggleFavorite(items);
                                    });
                                  },
                                  child: LiquidGlassLayer(
                                    child: LiquidGlass(
                                      shape: LiquidRoundedSuperellipse(
                                        borderRadius: 20,
                                      ),
                                      child: CircleAvatar(
                                        backgroundColor: items.favourite ? Colors.white : Colors.transparent,
                                        child: items.favourite
                                            ? Icon(Icons.favorite, color: kYellowColor)
                                            : Icon(Icons.favorite_border_outlined, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    items.name,
                                    style: GoogleFonts.poppins(
                                      fontSize: kSubHeaderTextSize,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                    ),
                                  ),

                                  LiquidGlassLayer(
                                    child: LiquidGlass(
                                      shape: LiquidRoundedSuperellipse(
                                        borderRadius: 15,
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        child: Text(
                                          items.category,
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

            const SizedBox(width: 80),

            // 👉 Right panel always visible
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Text(
                        "Preview",
                        style: GoogleFonts.poppins(
                          fontSize: kMiniHeaderTextSize,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 👇 Content
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left column
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Name
                                  Text(
                                    'Name',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: kTinyFontSize,
                                      color: kTabInactiveButtonTextColor,
                                    ),
                                  ),
                                  Text(
                                    'Nature Wallpaper',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontSize: kSubHeaderTextSize,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 30),

                                  // Tags
                                  Text(
                                    'Tags',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: kTinyFontSize,
                                      color: kTabInactiveButtonTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                   Wrap(
                                     spacing: 5,
                                     runSpacing: 5,
                                     children: [
                                       Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: kTabActiveButtonColor,
                                                borderRadius: BorderRadius.circular(
                                                  16,
                                                ),
                                              ),
                                              child: Text(
                                                'Nature',
                                                style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: kRegularFontSize,
                                                  color: Colors.black,
                                                ),

                                            ),
                                                                         ),
                                       Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: kTabActiveButtonColor,
                                                borderRadius: BorderRadius.circular(
                                                  16,
                                                ),
                                              ),
                                              child: Text(
                                                'Ambience',
                                                style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: kRegularFontSize,
                                                  color: Colors.black,
                                                ),

                                            ),
                                                                         ),

                                       Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: kTabActiveButtonColor,
                                                borderRadius: BorderRadius.circular(
                                                  16,
                                                ),
                                              ),
                                              child: Text(
                                                'Flowers',
                                                style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: kRegularFontSize,
                                                  color: Colors.black,
                                                ),

                                            ),
                                                                         ),
                                     ],
                                   ),
                                  const SizedBox(height: 40),

                                  // Description
                                  Text(
                                    'Description',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: kTinyFontSize,
                                      color: kTabInactiveButtonTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Flexible(
                                    child: FadingDescriptionText(
                                      text:
                                          """Discover the pure beauty of "Natural Essence" – your gateway to authentic, nature-inspired experiences. Let this unique collection elevate your senses and connect you with the unrefined elegance of the natural world. Embrace "Natural Essence" for a truly organic transformation in your daily life.""",
                                    ),
                                  ),
                                  const SizedBox(height: 40),

                                  // Action buttons
                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: [
                                      _iconButton(
                                        'assets/svg/iconamoon_share-2-fill.svg',
                                      ),
                                       _iconButton('assets/svg/uil_setting.svg'),
                                       _iconButton('assets/svg/icon-shrink.svg'),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 40),

                            // Right preview
                            ResponsiveHelper.isTablet(context) ? SizedBox.shrink() : Expanded(
                              child: Container(
                                margin: const EdgeInsets.only(left: 50),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      "assets/png/preview-mobile.png",
                                    ),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Bottom buttons
                    Padding(
                      padding: const EdgeInsets.all(40),
                      child: ResponsiveHelper.isTablet(context) ? Column(
                        spacing: 10,
                        children: [
                          _outlinedButton(
                            icon: Icons.favorite_border,
                            label: "Save to Favorites",
                            borderColor: Colors.black,


                          ),
                          InkWell(
                            onTap: () {
                              showGeneralDialog(
                                context: context,
                                barrierDismissible: true,
                                barrierLabel: "RightSidePanel",
                                transitionDuration: const Duration(
                                  milliseconds: 300,
                                ),
                                pageBuilder:
                                    (context, animation, secondaryAnimation) {
                                  return const RightSidePanel();
                                },
                                transitionBuilder:
                                    (
                                    context,
                                    animation,
                                    secondaryAnimation,
                                    child,
                                    ) {
                                  return SlideTransition(
                                    position:
                                    Tween<Offset>(
                                      begin: const Offset(1, 0),
                                      end: Offset.zero,
                                    ).animate(
                                      CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      ),
                                    ),
                                    child: child,
                                  );
                                },
                              );
                            },
                            child:  _outlinedButton(
                              label: "Save to Settings",
                              color: kYellowColor,
                              textColor: Colors.white,


                            ),
                          ),
                        ],
                      ) : Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        spacing: 10,
                        children: [
                          _outlinedButton(
                            icon: Icons.favorite_border,
                            label: "Save to Favorites",
                            borderColor: Colors.black,


                          ),
                           InkWell(
                            onTap: () {
                              showGeneralDialog(
                                context: context,
                                barrierDismissible: true,
                                barrierLabel: "RightSidePanel",
                                transitionDuration: const Duration(
                                  milliseconds: 300,
                                ),
                                pageBuilder:
                                    (context, animation, secondaryAnimation) {
                                      return const RightSidePanel();
                                    },
                                transitionBuilder:
                                    (
                                      context,
                                      animation,
                                      secondaryAnimation,
                                      child,
                                    ) {
                                      return SlideTransition(
                                        position:
                                            Tween<Offset>(
                                              begin: const Offset(1, 0),
                                              end: Offset.zero,
                                            ).animate(
                                              CurvedAnimation(
                                                parent: animation,
                                                curve: Curves.easeOut,
                                              ),
                                            ),
                                        child: child,
                                      );
                                    },
                              );
                            },
                            child:  _outlinedButton(
                              label: "Save to Settings",
                              color: kYellowColor,
                              textColor: Colors.white,


                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconButton(String assetPath) => Container(

    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: kTabActiveButtonColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: SvgPicture.asset(assetPath),
  );

  Widget _outlinedButton({IconData? icon, String? label, Color? color, Color? borderColor, Color? textColor}) => Container(
     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(26),
      color: color,
      border: Border.all(color: borderColor ?? Colors.transparent),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        icon != null ? Icon(icon, color: Colors.black) : SizedBox.shrink(),
        const SizedBox(width: 8),
        Align(
          alignment: Alignment.center,
          child: Text(
            label!,
             style: GoogleFonts.poppins(
              fontSize: kRegularFontSize,
              fontWeight: FontWeight.w500,
              color: textColor ?? Colors.black,
            ),
          ),
        ),
      ],
    ),
  );
}
