import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_state.dart';
import 'package:my_flutter_app/core/cubits/wallet_cubit/wallet_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      body: SafeArea(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {

            if (state is Authenticated) {

              final walletCubit = context.read<WalletCubit>();
              walletCubit.setToken(state.authedUser.token!);

              Navigator.pushReplacementNamed(
                  context,
                  '/productscreen'
              );
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("invalid_credentials".tr()),
                  backgroundColor: Colors.red,
                ),
              );
            }

          },

          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),

              child: Column(
                children: [

                  /// HEADER ICON
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xff4a90e2),
                          Color(0xff6c5ce7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(
                      Icons.lock_outline,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "welcome_back".tr(),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff2d3436),
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// FORM CARD
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                        )
                      ],
                    ),

                    child: Column(
                      children: [

                        /// EMAIL
                        _buildField(
                          controller: emailController,
                          label: "email".tr(),
                          icon: Icons.email,
                        ),

                        const SizedBox(height: 20),

                        /// PASSWORD
                        _buildField(
                          controller: passwordController,
                          label: "password".tr(),
                          icon: Icons.lock,
                          obscure: true,
                        ),

                        const SizedBox(height: 30),

                        /// LOGIN BUTTON
                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {

                            if (state is Authtenticating) {
                              return const CircularProgressIndicator();
                            }

                            return Column(
                              children: [

                                /// LOGIN
                                Container(
                                  width: double.infinity,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xff4a90e2),
                                        Color(0xff6c5ce7),
                                      ],
                                    ),
                                  ),

                                  child: TextButton(
                                    onPressed: () {

                                      context.read<AuthCubit>().login(
                                        email: emailController.text,
                                        password: passwordController.text,
                                      );

                                    },

                                    child: Text(
                                      "login".tr(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 18),

                                /// CREATE ACCOUNT
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                        context,
                                        "/registerscreen"
                                    );
                                  },

                                  child: const Text(
                                    "Create Account",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff6c5ce7),
                                    ),
                                  ),
                                ),

                              ],
                            );
                          },
                        ),

                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
  }) {

    return TextField(
      controller: controller,
      obscureText: obscure,

      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),

        filled: true,
        fillColor: const Color(0xfff1f2f6),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}