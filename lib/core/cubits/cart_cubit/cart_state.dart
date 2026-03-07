import 'package:my_flutter_app/core/models/product.dart';

abstract class CartState {}

class CartEmpty extends CartState {}

class CartUpdated extends CartState {
  final List<Product> cartItems;

  CartUpdated({required this.cartItems});
}
