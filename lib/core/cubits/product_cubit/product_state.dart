import 'package:my_flutter_app/core/models/product.dart';

abstract class ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  List<Product> productS = [];
  ProductLoaded({required this.productS});
}

class ProductError extends ProductState {}

class DetailsProduct extends ProductState {
  Product getproduct;
  DetailsProduct({required this.getproduct});
}

class CarProduct extends ProductState {}
