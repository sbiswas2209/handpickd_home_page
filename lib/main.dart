import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handpickd_home_page/data/repositories/product_repository.dart';
import 'package:handpickd_home_page/domain/cubits/home_cubit.dart';
import 'package:handpickd_home_page/presentation/views/home_page.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => HomeCubit(ProductRepositoryImpl()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 847),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Color(0XFFBB8C46)),
            scaffoldBackgroundColor: const Color(0XFFEAECE9),
            fontFamily: 'Kalam',
          ),
          home: child,
        );
      },
      child: const HomePage(),
    );
  }
}
