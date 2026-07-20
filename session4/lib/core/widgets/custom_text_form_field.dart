import 'package:flutter/material.dart';
import 'package:session4/presentaion/cubit/app_theme_state.dart';
import '../../presentaion/cubit/app_theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({required this.hintText, required this.controller, required this.button, this.suffixIcon,required this.borderColor});
  final String hintText;
  final TextEditingController controller;
  final Widget? suffixIcon;
  final bool button;
  final Color borderColor;

  @override
  State<CustomTextFormField> createState() => CustomTextFormFieldState();
}

class CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isObscured= true;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state){return TextFormField(
      controller: widget.controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "This field cannot be empty";
        }
        if (widget.button) {
          if (value.length < 8) {
            return "Password must be at least 8 characters";
          }
        } 
        return null;
      },
      style: TextStyle(),
      decoration: InputDecoration(
        hintText: widget.hintText,
        
        labelStyle: TextStyle(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: state.isDark? Colors.white:Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: state.isDark? Colors.white:Colors.black),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: state.isDark? Colors.white:Colors.black),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: state.isDark? Colors.white:Colors.black),
        ),
        suffixIcon: widget.button ? IconButton(
      icon: Icon(
        isObscured ? Icons.visibility : Icons.visibility_off,
        color: Colors.grey,
      ),
      onPressed: () {
          setState(() {
            isObscured = !isObscured;
          });
        }):null,
      ),
      obscureText: widget.button ?isObscured:false,
  
    );
  }  );
}}
