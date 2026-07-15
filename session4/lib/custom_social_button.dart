import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session4/app_theme_cubit.dart';
import 'package:session4/app_theme_state.dart';

class custom_social_button extends StatelessWidget {
  custom_social_button({required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state){return  
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: state.isDark? Colors.white:Colors.black,
          border: Border.all(),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset("assets/images/$image",
          height: 30,
          width: 30,
        ),
    );
  });}
}