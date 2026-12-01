import 'package:flutter/material.dart';


class AppColors{
  static const  Color primary =
      Color(0xffb96b35);
  static  const Color background=
  Color(0xFFF7E9D5);
  static const Color Text=
      Color(0xff3d332b);
  static const Color card =
      Color(0xffffffff);
}
class AppTheme {
  static ThemeData lightTheme= ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor:
    AppColors.background,

    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary)
  );

}