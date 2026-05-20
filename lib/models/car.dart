import 'package:json_annotation/json_annotation.dart';

part 'car.g.dart';

@JsonSerializable()
class Car {
  final int id;
  final String name;
  final String brand;
  final String imageUrl;
  final int price;
  final int? oldPrice;
  final int year;
  final int mileage;
  final String transmission;
  final String color;
  final String description;
  final bool isFeatured;
  final List<Map<String, String>> trims;
  final double rating;
  final int reviews;
  final String sellerName;
  final String location;

  const Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.price,
    required this.oldPrice,
    required this.year,
    required this.mileage,
    required this.transmission,
    required this.color,
    required this.description,
    required this.isFeatured,
    required this.trims,
    required this.rating,
    required this.reviews,
    required this.sellerName,
    required this.location,
  });

  factory Car.fromJson(Map<String, dynamic> json) => _$CarFromJson(json);

  Map<String, dynamic> toJson() => _$CarToJson(this);
}