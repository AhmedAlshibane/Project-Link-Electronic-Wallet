import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/cart_cubit/cart_cubit.dart';
import 'package:my_flutter_app/core/cubits/cart_cubit/cart_state.dart';
import 'package:my_flutter_app/core/cubits/product_cubit/product_cubit.dart';
import 'package:my_flutter_app/core/cubits/product_cubit/product_state.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_state.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  Widget _drawerItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color color = Colors.black87,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w500, color: color),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      hoverColor: Colors.blue.withOpacity(0.1),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("products".tr()),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, "/splashScreen");
              },
              child: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  int count = 0;
                  if (state is CartUpdated) {
                    count = state.cartItems.length;
                  }
                  return Stack(
                    alignment: Alignment.topRight,
                    children: [
                      const Icon(Icons.shopping_cart_sharp),
                      if (count > 0)
                        CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.red,
                          child: Text(
                            "$count",
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
      drawer: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is Authenticated) {
            final user = state.authedUser;
            return Drawer(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(top: 50, bottom: 20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blueAccent, Colors.blue],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      children: [

                        const SizedBox(height: 10),
                        Text(
                          user.name!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          user.email!,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      children: [
                        _drawerItem(Icons.home, "home".tr(), () {}),
                        _drawerItem(Icons.settings, "settings".tr(), () {
                          Navigator.pushNamed(context, '/profileScreen');
                        }),
                        const Divider(height: 30),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey.shade100,
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: context.locale.languageCode,
                              isExpanded: true,
                              icon: const Icon(Icons.language),
                              items: [
                                DropdownMenuItem(
                                  value: "ar",
                                  child: Text("arabic".tr()),
                                ),
                                DropdownMenuItem(
                                  value: "en",
                                  child: Text("english".tr()),
                                ),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  context.setLocale(Locale(value));
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _drawerItem(Icons.logout, "logout".tr(), () {
                          context.read<AuthCubit>().logout();
                          Navigator.pushReplacementNamed(
                            context,
                            '/loginscreen',
                          );
                        }, color: Colors.red),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const Drawer();
        },
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductLoaded) {
            final products = state.productS;
            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemCount: products.length,
              itemBuilder: (ctx, index) {
                final product = products[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/detailScreen',
                      arguments: product,
                    );
                  },
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 6,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(10),
                            ),
                            child: Image.network(
                              product.thumbnail!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.title!,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  product.category!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                  ),
                                ),
                                const Spacer(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${product.price}",
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context.read<CartCubit>().addToCart(
                                          product,
                                        );
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text("added_to_cart".tr()),
                                            duration: const Duration(
                                              seconds: 1,
                                            ),
                                            behavior: SnackBarBehavior.floating,
                                            backgroundColor: Colors.green,
                                          ),
                                        );
                                      },
                                      child: const Icon(
                                        Icons.shopping_cart_sharp,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return Center(child: Text("no_products_found".tr()));
        },
      ),
    );
  }
}
