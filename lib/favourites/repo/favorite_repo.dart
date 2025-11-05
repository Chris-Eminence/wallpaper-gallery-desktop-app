import 'package:deskopapp/category_details_page/models/wallpaper_model.dart';


class FavoritesRepository {
  static List<BrowseWallpaperModel> favoriteWallpapers = [];

  static void toggleFavorite(BrowseWallpaperModel item) {
    item.favourite = !item.favourite;

    if (item.favourite) {
      favoriteWallpapers.add(item);
    } else {
      favoriteWallpapers.remove(item);
    }
  }

  static List<BrowseWallpaperModel> getFavorites() {
    return favoriteWallpapers;
  }
}