import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final namecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final mobilecontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final passwordconfirmationcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      body: SafeArea(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is Authenticated) {
              Navigator.pushReplacementNamed(context, '/loginscreen');
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text( "Registration Failed "),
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
                  /// Icon Header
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
                      Icons.person_add,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff2d3436),
                    ),
                  ),

                  const SizedBox(height: 35),

                  /// Form Card
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildField(
                          controller: namecontroller,
                          label: "Full Name",
                          icon: Icons.person,
                        ),
                        const SizedBox(height: 15),
                        _buildField(
                          controller: emailcontroller,
                          label: "Email",
                          icon: Icons.email,
                        ),
                        const SizedBox(height: 15),
                        _buildField(
                          controller: mobilecontroller,
                          label: "Mobile",
                          icon: Icons.phone,
                        ),
                        const SizedBox(height: 15),
                        _buildField(
                          controller: passwordcontroller,
                          label: "Password",
                          icon: Icons.lock,
                          obscure: true,
                        ),
                        const SizedBox(height: 15),
                        _buildField(
                          controller: passwordconfirmationcontroller,
                          label: "Confirm Password",
                          icon: Icons.lock_outline,
                          obscure: true,
                        ),
                        const SizedBox(height: 25),

                        /// Register Button Gradient
                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {
                            if (state is Authtenticating) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            return Container(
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
                                  context.read<AuthCubit>().register(
                                    name: namecontroller.text,
                                    email: emailcontroller.text,
                                    mobile: mobilecontroller.text,
                                    password: passwordcontroller.text,
                                    passwordconfirmation:
                                    passwordconfirmationcontroller.text,
                                  );
                                },
                                child: const Text(
                                  "Register",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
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