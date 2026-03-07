import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/cart_cubit/cart_cubit.dart';
import 'package:my_flutter_app/core/cubits/cart_cubit/cart_state.dart';
import 'package:my_flutter_app/core/cubits/wallet_cubit/wallet_cubit.dart';
import 'package:my_flutter_app/core/cubits/wallet_cubit/wallet_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String selectedWallet = "jaib";

  final TextEditingController pinController = TextEditingController();
  final TextEditingController otpController = TextEditingController();


  void _closeDialog() {
    if (Navigator.canPop(context)) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }


  void _showPinDialog(double totalPrice, List<Map<String, dynamic>> listitem) {
    pinController.clear();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Enter PIN"),
        content: TextField(
          controller: pinController,
          keyboardType: TextInputType.number,
          obscureText: true,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context, rootNavigator: true).pop();

              context.read<WalletCubit>().executeBuyOnline(
                wallet: "jaib",
                amount: totalPrice.toInt(),
                listitem: listitem,
                code: pinController.text,
              );
            },
            child: const Text("Confirm"),
          )
        ],
      ),
    );
  }


  void _showOtpDialog(List<Map<String, dynamic>> listitem) {
    otpController.clear();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Enter OTP"),
        content: TextField(
          controller: otpController,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context, rootNavigator: true).pop();

              context.read<WalletCubit>().executeotpByOnline(
                otp: otpController.text,
                listitem: listitem,
              );
            },
            child: const Text("Verify"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart Payment"),
        centerTitle: true,
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<WalletCubit, PaymentState>(
            listener: (context, state) {
              if (state is PaymentLoading) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) =>
                  const Center(child: CircularProgressIndicator()),
                );
              }

              if (state is PaymentSuccess) {
                _closeDialog();
                context.read<CartCubit>().emit(CartEmpty());
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Payment Success"),
                  ),
                );
              }

              if (state is PaymentOtpRequired) {
                _closeDialog();
                _showOtpDialog(state.listitem);
              }

              if (state is PaymentError) {
                _closeDialog();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Payment Failed"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartEmpty) {
              return const Center(child: Text("Cart is empty"));
            }

            if (state is CartUpdated) {
              final cartItems = state.cartItems;

              final totalPrice = cartItems.fold<double>(
                  0, (sum, item) => sum + (item.price! * item.qty));

              final listitem = cartItems.map((product) {
                return {
                  "id": product.id,
                  "name": product.title,
                  "quantity": product.qty,
                  "price": product.price,
                };
              }).toList();

              return Column(
                children: [
                  /// Wallet Select
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: selectedWallet == "jaib"
                                  ? Colors.blue
                                  : null,
                            ),
                            onPressed: () {
                              setState(() {
                                selectedWallet = "jaib";
                              });
                            },
                            child: const Text("Jaib"),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: selectedWallet == "floosak"
                                  ? Colors.blue
                                  : null,
                            ),
                            onPressed: () {
                              setState(() {
                                selectedWallet = "floosak";
                              });
                            },
                            child: const Text("Floosak"),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Products
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final product = cartItems[index];
                        return Card(
                          child: ListTile(
                            leading: Image.network(
                              product.thumbnail ?? "",
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                            title: Text(product.title ?? ""),
                            subtitle: Text("${product.qty} x ${product.price}"),
                            trailing: Text(
                              "\$${(product.price! * product.qty).toStringAsFixed(2)}",
                              style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  /// Total
                  Container(
                    padding: const EdgeInsets.all(20),
                    color: Colors.grey.shade200,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "\$${totalPrice.toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.red),
                        ),
                      ],
                    ),
                  ),

                  /// Checkout
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (totalPrice > 30000) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Cannot pay more than 30000 ❌"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if (selectedWallet == "jaib") {
                            _showPinDialog(totalPrice, listitem);
                          } else {
                            context.read<WalletCubit>().executeBuyOnline(
                              wallet: "floosak",
                              amount: totalPrice.toInt(),
                              listitem: listitem,
                              code: "1112",
                            );
                          }
                        },
                        child: const Text("Checkout"),
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}