// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Car _$CarFromJson(Map<String, dynamic> json) => Car(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  brand: json['brand'] as String,
  imageUrl: json['imageUrl'] as String,
  price: (json['price'] as num).toInt(),
  oldPrice: (json['oldPrice'] as num?)?.toInt(),
  year: (json['year'] as num).toInt(),
  mileage: (json['mileage'] as num).toInt(),
  transmission: json['transmission'] as String,
  color: json['color'] as String,
  description: json['description'] as String,
  isFeatured: json['isFeatured'] as bool,
  trims: (json['trims'] as List<dynamic>)
      .map((e) => Map<String, String>.from(e as Map))
      .toList(),
  rating: (json['rating'] as num).toDouble(),
  reviews: (json['reviews'] as num).toInt(),
  sellerName: json['sellerName'] as String,
  location: json['location'] as String,
);

Map<String, dynamic> _$CarToJson(Car instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'brand': instance.brand,
  'imageUrl': instance.imageUrl,
  'price': instance.price,
  'oldPrice': instance.oldPrice,
  'year': instance.year,
  'mileage': instance.mileage,
  'transmission': instance.transmission,
  'color': instance.color,
  'description': instance.description,
  'isFeatured': instance.isFeatured,
  'trims': instance.trims,
  'rating': instance.rating,
  'reviews': instance.reviews,
  'sellerName': instance.sellerName,
  'location': instance.location,
};
