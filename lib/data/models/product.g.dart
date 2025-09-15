// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
  sku: json['sku'] as String,
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  unit: json['unit'] as String,
  imgAsset: _imgAssetFromJson(json['img_asset']),
  discount: (json['discount'] as num?)?.toDouble(),
  isFresh: json['is_fresh'] as bool? ?? false,
  hasBeenOrdered: json['has_been_ordered'] as bool? ?? false,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  varieties: (json['varieties'] as num?)?.toInt(),
);

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
  'sku': instance.sku,
  'name': instance.name,
  'price': instance.price,
  'unit': instance.unit,
  'img_asset': instance.imgAsset,
  'discount': instance.discount,
  'is_fresh': instance.isFresh,
  'has_been_ordered': instance.hasBeenOrdered,
  'tags': instance.tags,
  'varieties': instance.varieties,
};
