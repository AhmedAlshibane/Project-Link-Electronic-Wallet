import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:my_flutter_app/core/cubits/cart_cubit/cart_cubit.dart';
import 'package:my_flutter_app/core/cubits/product_cubit/product_cubit.dart';
import 'package:my_flutter_app/core/cubits/wallet_cubit/wallet_cubit.dart';
import 'package:my_flutter_app/core/views/screens/Tasksmallproject/cart_screen.dart';
import 'package:my_flutter_app/core/views/screens/Tasksmallproject/details_screen.dart';
import 'package:my_flutter_app/core/views/screens/Tasksmallproject/product_screen.dart';
import 'package:my_flutter_app/core/views/screens/Tasksmallproject/login_screen.dart';
import 'package:my_flutter_app/core/views/screens/Tasksmallproject/profile_screen.dart';
import 'package:my_flutter_app/core/views/screens/Tasksmallproject/register_screen.dart';

void main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale("en"), Locale("ar")],
      path: "assets/translations",
      fallbackLocale: const Locale("en"),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (ctx) => AuthCubit()),
        BlocProvider(create: (ctx) => ProductCubit()..allproduct()),
        BlocProvider(create: (ctx) => CartCubit()),
        BlocProvider(create: (ctx) => WalletCubit()),
      ],
      child: MaterialApp(
        routes: {
          '/detailScreen': (context) => DetailsScreen(),
          '/profileScreen': (context) => ProfileScreen(),
          '/productscreen': (context) => ProductScreen(),
          '/loginscreen': (context) => LoginScreen(),
          '/splashScreen': (context) => SplashScreen(),
          '/registerscreen': (context) => RegisterScreen(),
        },
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: LoginScreen(),
      ),
    );
  }
}
