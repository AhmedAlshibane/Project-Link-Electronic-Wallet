import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_state.dart';
// import 'package:my_flutter_app/core/views/screens/Tasksmallproject/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple.shade800,
                  const Color.fromARGB(255, 216, 181, 222),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: BlocBuilder<AuthCubit, AuthState>(
              builder: (ctx, state) {
                if (state is! Authenticated) {
                  return Center(
                    child: Text(
                      "user_not_logged".tr(),
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  );
                }
                Authenticated authed = state;

                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  child: Column(
                    children: [
                      // CircleAvatar(
                      //   radius: 70,
                      //   backgroundColor: Colors.white,
                      //   backgroundImage: NetworkImage(
                      //     authed.authedUser.image ??
                      //         "https://via.placeholder.com/150",
                      //   ),
                      // ),
                      // const SizedBox(height: 20),
                      Text(
                        authed.authedUser.name ?? "no_name".tr(),
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        authed.authedUser.email ?? "no_email".tr(),
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 30),
                      ProfileCard(
                        name: authed.authedUser.name ?? "Unknown",
                        email: authed.authedUser.email ?? "Unknown",
                        mobile: authed.authedUser.mobile ?? "Unknown",

                        // gender: authed.authedUser.gender ?? "Unknown",
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            backgroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            context.read<AuthCubit>().logout();
                            Navigator.pushReplacementNamed(
                              context,
                              '/loginscreen',
                            );
                            // Navigator.pushReplacement(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (ctx) => LoginScreen(),
                            //   ),
                            // );
                          },
                          child: Text(
                            "logout".tr(),
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final String mobile;

  const ProfileCard({
    super.key,
    required this.name,
    required this.email,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          ProfileTile(icon: Icons.person, title: "username".tr(), value: name),
          const SizedBox(height: 15),
          ProfileTile(icon: Icons.email, title: "email".tr(), value: email),
          const SizedBox(height: 15),
          // ProfileTile(icon: Icons.male, title: "gender".tr(), value: gender),
          const SizedBox(height: 15),
          ProfileTile(
            icon: Icons.settings,
            title: "settings".tr(),
            value: "",
            isArrow: true,
          ),
        ],
      ),
    );
  }
}

class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool isArrow;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.isArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const Spacer(),
        if (value.isNotEmpty) Text(value, style: const TextStyle(fontSize: 16)),
        if (isArrow) const Icon(Icons.arrow_forward_ios, size: 16),
      ],
    );
  }
}
