import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/product_cubit/product_state.dart';
import 'package:my_flutter_app/core/models/product.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductLoading());

  Future<void> allproduct() async {
    try {
      emit(ProductLoading());

      Dio dio = Dio();
      Response res = await dio.get("https://dummyjson.com/products");

      Map<String, dynamic> body = res.data;
      List<dynamic> apiproduct = body["products"]; // ✅ هنا التصحيح

      List<Product> product = apiproduct
          .map((x) => Product.fromJson(x))
          .toList();

      emit(ProductLoaded(productS: product));
    } catch (e) {
      emit(ProductError());
    }
  }

  getProduct(Product product) {
    emit(DetailsProduct(getproduct: product));
  }
}
