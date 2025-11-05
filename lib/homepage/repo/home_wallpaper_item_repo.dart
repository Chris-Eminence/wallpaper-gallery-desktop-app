import '../model/home_model.dart';

class HomeWallpaperRepository {
  static final List<WallpaperCategoryModel> categories = [
    WallpaperCategoryModel(
      name: "Nature",
      shortDescription: "Mountains, Forest and Landscapes",
      numberOfWallpapers: 3,
      image: "assets/png/image1.png",
    ),
    WallpaperCategoryModel(
      name: "Abstract",
      shortDescription: "Modern Geometric and artistic designs",
      numberOfWallpapers: 4,
      image: "assets/png/image2.png",
    ),
    WallpaperCategoryModel(
      name: "Urban",
      shortDescription: "Cities, architecture and street",
      numberOfWallpapers: 6,
      image: "assets/png/image3.png",
    ),
    WallpaperCategoryModel(
      name: "Space",
      shortDescription: "Cosmos, planets, and galaxies",
      numberOfWallpapers: 3,
      image: "assets/png/image4.png",
    ),
    WallpaperCategoryModel(
      name: "Minimalist",
      shortDescription: "Clean, simple, and elegant",
      numberOfWallpapers: 6,
      image: "assets/png/image5.png",
    ),

    WallpaperCategoryModel(
      name: "Animals",
      shortDescription: "Wildlife and nature photography",
      numberOfWallpapers: 4,
      image: "assets/png/image6.png",
    ),
  ];
}
