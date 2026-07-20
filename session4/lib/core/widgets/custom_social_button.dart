import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/presentaion/cubit/app_theme_cubit.dart';
import 'package:session4/presentaion/cubit/app_theme_state.dart';
import 'package:session4/app/routing/routes.dart';

class CustomSocialButton extends StatelessWidget {
  CustomSocialButton({required this.image, required this.borderColor});
  final String image;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state){return  
      IconButton(
        onPressed: () {context.pushNamed(Routes.homePage,);},
        icon: Image.asset("assets/images/$image",
          height: 30,
          width: 30,
        ),
    );
  });}
}