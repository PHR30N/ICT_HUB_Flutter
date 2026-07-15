import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/routes.dart';

class custom_transition extends StatelessWidget {
  custom_transition({required this.email, required this.page_name, required this.password});
  final TextEditingController email;
  final TextEditingController password;
  final String page_name;
  final Map<String, List<String>> map = {"login": ["Hello from login page!","Sign up"],"sign up":["Already have an account?","Login"]};
  @override
  Widget build(BuildContext context) {
    return  
      Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(map[page_name]![0],style: TextStyle(color: Colors.grey),),
                        GestureDetector(
                          onTap: () {
                          context.replaceNamed(page_name == "login"?Routes.sign_up_page:Routes.login_page,
                            queryParameters: {"email": email.text,"password":password.text});
                          },
                          child: Text(
                            " ${map[page_name]![1]}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
  }
}