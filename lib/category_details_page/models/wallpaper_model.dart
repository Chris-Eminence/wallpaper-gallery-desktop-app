class BrowseWallpaperModel {
  final String name;
  final List<String> tags;
  final String description;
  final String image;
  final String category;
  final String previewImage;
  bool favourite;

  BrowseWallpaperModel({
    required this.name,
    required this.tags,
    required this.category,
    required this.description,
    required this.image,
    required this.previewImage,
    this.favourite = false,
  });

  // Factory constructor to create from JSON
  factory BrowseWallpaperModel.fromJson(Map<String, dynamic> json) {
    return BrowseWallpaperModel(
      name: json['name'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      previewImage: json['previewImage'] ?? '',
      favourite: json['favourite'] ?? false,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'tags': tags,
      'description': description,
      'image': image,
      'category': category,
      'previewImage': previewImage,
      'favourite': favourite,
    };
  }

  // CopyWith method for easy updates
  BrowseWallpaperModel copyWith({
    String? name,
    List<String>? tags,
    String? description,
    String? image,
    String? previewImage,
    String? category,
    bool? favourite,
  }) {
    return BrowseWallpaperModel(
      name: name ?? this.name,
      tags: tags ?? this.tags,
      category: category ?? this.category,
      description: description ?? this.description,
      image: image ?? this.image,
      previewImage: previewImage ?? this.previewImage,
      favourite: favourite ?? this.favourite,
    );
  }
}
