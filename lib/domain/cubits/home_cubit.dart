import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:handpickd_home_page/data/repositories/product_repository.dart';
import 'package:handpickd_home_page/domain/states/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final ProductRepository productRepository;

  HomeCubit(this.productRepository) : super(HomeInitial());

  Future<void> fetchProducts() async {
    try {
      emit(HomeLoading());
      await Future.delayed(const Duration(milliseconds: 200));
      final products = await productRepository.getProducts();
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(HomeError("Failed to load products"));
    }
  }

  void filterItems(String category) async {
    try {
      category = category.toUpperCase();
      emit(HomeLoading());
      await Future.delayed(const Duration(milliseconds: 200));
      final products = await productRepository.getProducts();
      if (category == "All") {
        emit(ProductsLoaded(products));
      } else {
        final filteredProducts = products
            .where((product) => product.tags?.contains(category) ?? false)
            .toList();
        emit(ProductsLoaded(filteredProducts));
      }
    } catch (e) {
      emit(HomeError("Failed to filter products"));
    }
  }
}
