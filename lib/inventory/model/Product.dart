// lib/model/Product.dart
import 'package:flutter/material.dart';
import 'package:kampus/inventory/service/api_service.dart';

class InventoryItem {
  final int id;
  final String name;
  final String description;
  final int price;
  final int stock;
  final String? image;
  final DateTime createdAt;
  final DateTime updatedAt;

  InventoryItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InventoryItem.fromJson(Map<String, dynamic> json) {
    return InventoryItem(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? json['descriptions'] ?? '',
      price: json['price'] ?? 0,
      stock: json['stock'] ?? 0,
      image: json['image'] ?? json['image_url'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'image': image,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  //Getter untuk URL gambar
  String get imageUrl {
    if (image == null || image!.isEmpty) return '';

    // Jika sudah URL lengkap, return as is
    if (image!.startsWith('http://') || image!.startsWith('https://')) {
      return image!;
    }

    // Jika hanya filename/path, bangun URL
    return ApiService.getImageUrl(image!);
  }

  // Helper untuk format harga
  String get formattedPrice =>
      'Rp ${price.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';

  // Helper untuk status stok
  String get stockStatus => stock > 0 ? 'Tersedia: $stock' : 'Stok Habis';
  MaterialColor get stockColor => stock > 0 ? Colors.green : Colors.red;
}
