import 'package:handpickd_home_page/data/models/product.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class ProductsLoaded extends HomeState {
  final List<Product> products;

  ProductsLoaded(this.products);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
