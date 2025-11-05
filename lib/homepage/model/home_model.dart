class WallpaperCategoryModel {
  final String name;
  final String image;
  final String shortDescription;
  final int numberOfWallpapers;

  WallpaperCategoryModel({
    required this.name,
    required this.image,
    required this.shortDescription,
    required this.numberOfWallpapers,
  });

  // Create from JSON
  factory WallpaperCategoryModel.fromJson(Map<String, dynamic> json) {
    return WallpaperCategoryModel(
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      shortDescription: json['shortDescription'] ?? '',
      numberOfWallpapers: json['numberOfWallpapers'] ?? 0,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'shortDescription': shortDescription,
      'numberOfWallpapers': numberOfWallpapers,
    };
  }

  // CopyWith for flexibility
  WallpaperCategoryModel copyWith({
    String? name,
    String? image,
    String? shortDescription,
    int? numberOfWallpapers,
  }) {
    return WallpaperCategoryModel(
      name: name ?? this.name,
      image: image ?? this.image,
      shortDescription: shortDescription ?? this.shortDescription,
      numberOfWallpapers: numberOfWallpapers ?? this.numberOfWallpapers,
    );
  }
}
