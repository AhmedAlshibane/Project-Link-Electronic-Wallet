import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/models/product.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartEmpty());

  void addToCart(Product product) {
    if (state is CartEmpty) {
      product.qty = 1;
      emit(CartUpdated(cartItems: [product]));
    } else if (state is CartUpdated) {
      final currentItems = List<Product>.from((state as CartUpdated).cartItems);
      final index = currentItems.indexWhere((p) => p.id == product.id);
      if (index >= 0) {
        currentItems[index].qty += 1;
      } else {
        product.qty = 1;
        currentItems.add(product);
      }
      emit(CartUpdated(cartItems: currentItems));
    }
  }

  void removeFromCart(Product product) {
    if (state is CartUpdated) {
      final currentItems = List<Product>.from((state as CartUpdated).cartItems);
      currentItems.removeWhere((p) => p.id == product.id);
      if (currentItems.isEmpty) {
        emit(CartEmpty());
      } else {
        emit(CartUpdated(cartItems: currentItems));
      }
    }
  }

  void increaseQuantity(Product product) {
    if (state is CartUpdated) {
      final currentItems = List<Product>.from((state as CartUpdated).cartItems);
      final index = currentItems.indexWhere((p) => p.id == product.id);
      if (index >= 0) {
        currentItems[index].qty += 1;
        emit(CartUpdated(cartItems: currentItems));
      }
    }
  }

  void decreaseQuantity(Product product) {
    if (state is CartUpdated) {
      final currentItems = List<Product>.from((state as CartUpdated).cartItems);
      final index = currentItems.indexWhere((p) => p.id == product.id);
      if (index >= 0) {
        if (currentItems[index].qty > 1) {
          currentItems[index].qty -= 1;
        } else {
          currentItems.removeAt(index);
        }
        if (currentItems.isEmpty) {
          emit(CartEmpty());
        } else {
          emit(CartUpdated(cartItems: currentItems));
        }
      }
    }
  }
}
