import 'package:flutter/material.dart';

class custom_social_button extends StatelessWidget {
  custom_social_button({required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return  
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset("assets/images/$image",
          height: 30,
          width: 30,
        ),
    );
  }
}