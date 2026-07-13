import 'package:flutter/material.dart';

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
    return TextFormField(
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
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: widget.hintText,
        
        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.white),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.white),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.white),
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
  }  
}
