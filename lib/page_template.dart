import 'package:deskopapp/browser_page/ui/browse_page.dart';
import 'package:deskopapp/constants/color_constants.dart';
import 'package:deskopapp/constants/dimenstions.dart';
import 'package:deskopapp/favourites/ui/favourite_page.dart';
import 'package:deskopapp/homepage/ui/homepage.dart';
import 'package:deskopapp/settings_page/ui/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class PageTemplate extends StatefulWidget {
  const PageTemplate({super.key});

  @override
  State<PageTemplate> createState() => _PageTemplateState();
}

class _PageTemplateState extends State<PageTemplate> {
  int _selectedIndex = 0;

  // Example pages to display
  final List<Widget> _pages = const [
    Homepage(),
    BrowsePage(),
    FavoritePage(),
    SettingsPage(),
  ];

  // Tab items
  final List<_TabItem> _tabs = [
    _TabItem(
      label: "Home",
      inactiveIcon: SvgPicture.asset(
        'assets/svg/home-inactive-icon.svg',
        colorFilter: ColorFilter.mode(
          kTabInactiveButtonTextColor,
          BlendMode.srcIn,
        ),
      ),
      activeIcon: SvgPicture.asset('assets/svg/home-active-icon.svg'),
    ),
    _TabItem(
      label: "Browse",
      inactiveIcon: SvgPicture.asset(
        'assets/svg/browse-inactive-icon.svg',
        colorFilter: ColorFilter.mode(
          kTabInactiveButtonTextColor,
          BlendMode.srcIn,
        ),
      ),
      activeIcon: SvgPicture.asset('assets/svg/browse-active-icon.svg'),
    ),
    _TabItem(
      label: "Favourite",
      inactiveIcon: SvgPicture.asset(
        'assets/svg/favorite-inactive-icon.svg',
        colorFilter: ColorFilter.mode(
          kTabInactiveButtonTextColor,
          BlendMode.srcIn,
        ),
      ),
      activeIcon: SvgPicture.asset('assets/svg/favorite-active-icon.svg'),
    ),
    _TabItem(
      label: "Settings",
      inactiveIcon: SvgPicture.asset(
        'assets/svg/settings-inactive-icon.svg',
        colorFilter: ColorFilter.mode(
          kTabInactiveButtonTextColor,
          BlendMode.srcIn,
        ),
      ),
      activeIcon: SvgPicture.asset('assets/svg/settings-active-icon.svg'),
    ),
  ];

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding),
          color: Colors.white,
          child: Row(
            children: [
              // Left: App logo
              Row(
                children: [
                  SvgPicture.asset('assets/svg/wallpaper_studio.svg'),
                  const SizedBox(width: 8),
                  Text(
                    'Wallpaper Studio',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: kTinyFontSize,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Right: Navigation buttons
              Row(
                children: List.generate(_tabs.length, (index) {
                  final tab = _tabs[index];
                  final bool isActive = _selectedIndex == index;

                  return GestureDetector(
                    onTap: () => _onTabSelected(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 20,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),

                      decoration: isActive
                          ? BoxDecoration(
                              color: kTabActiveButtonColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: kBorderColor),
                            )
                          : null,
                      child: Row(
                        children: [
                          isActive ? tab.activeIcon : tab.inactiveIcon,
                          const SizedBox(width: 6),
                          Text(
                            tab.label,
                            style: GoogleFonts.poppins(
                              fontSize: kTinyFontSize,
                              color: isActive
                                  ? kTabActiveButtonTextColor
                                  : kTabInactiveButtonTextColor,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
      ),
    );
  }
}

// Helper class for tab items
class _TabItem {
  final String label;
  final Widget inactiveIcon;
  final Widget activeIcon;

  _TabItem({
    required this.label,
    required this.inactiveIcon,
    required this.activeIcon,
  });
}
