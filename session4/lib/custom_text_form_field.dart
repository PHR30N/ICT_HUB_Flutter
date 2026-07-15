import 'package:flutter/material.dart';
import 'package:session4/app_theme_state.dart';
import 'app_theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class custom_text_form_field extends StatefulWidget {
  const custom_text_form_field(this.hintText, this.controller, this.button, this.suffixIcon);
  final String hintText;
  final TextEditingController controller;
  final Widget? suffixIcon;
  final bool button;

  @override
  State<custom_text_form_field> createState() => _custom_text_form_fieldState();
}

class _custom_text_form_fieldState extends State<custom_text_form_field> {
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
        else {
          if (!value.contains('@')) {
            return "Please enter a valid email address (@)";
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
