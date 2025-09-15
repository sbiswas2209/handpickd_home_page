import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:handpickd_home_page/data/models/product.dart';
import 'package:handpickd_home_page/gen/assets.gen.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async {
    final json = await rootBundle.loadString(Assets.data.data);
    final data = jsonDecode(json);
    List<Product> products = (data as List)
        .map((e) => Product.fromJson(e))
        .toList();
    return products;
  }
}
