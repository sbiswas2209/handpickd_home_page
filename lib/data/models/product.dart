import 'package:json_annotation/json_annotation.dart';

part 'product.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Product {
  final String sku;
  final String name;
  final double price;
  final String unit;
  @JsonKey(fromJson: _imgAssetFromJson)
  final String imgAsset;
  final double? discount;
  final bool isFresh;
  final bool hasBeenOrdered;
  final List<String>? tags;
  final int? varieties;

  const Product({
    required this.sku,
    required this.name,
    required this.price,
    required this.unit,
    required this.imgAsset,
    this.discount,
    this.isFresh = false,
    this.hasBeenOrdered = false,
    this.tags,
    this.varieties,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

String _imgAssetFromJson(dynamic assetName) => 'assets/remote/$assetName';
