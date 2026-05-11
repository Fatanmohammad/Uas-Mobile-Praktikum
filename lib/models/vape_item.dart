// lib/models/vape_item.dart
class VapeItem {
  final int id;
  final String name;
  final String category;
  final String imageAsset; // nama file gambar tanpa extension
  final String description;

  VapeItem({
    required this.id,
    required this.name,
    required this.category,
    required this.imageAsset,
    required this.description,
  });

  // Konversi dari Map (SQLite)
  factory VapeItem.fromMap(Map<String, dynamic> map) {
    return VapeItem(
      id: map['id'] as int,
      name: map['name'] as String,
      category: map['category'] as String,
      imageAsset: map['image_asset'] as String,
      description: map['description'] as String,
    );
  }

  // Konversi ke Map (untuk insert SQLite)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'image_asset': imageAsset,
      'description': description,
    };
  }
}
