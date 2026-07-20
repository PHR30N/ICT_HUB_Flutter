import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/app/routing/routes.dart';

class CustomTransition extends StatelessWidget {
  CustomTransition({required this.username, required this.pageName, required this.password});
  final TextEditingController username;
  final TextEditingController password;
  final String pageName;
  final Map<String, List<String>> map = {"login": ["Hello from login page!","Sign up"],"sign up":["Already have an account?","Login"]};
  @override
  Widget build(BuildContext context) {
    return  
      Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(map[pageName]![0],style: TextStyle(color: Colors.grey),),
                        GestureDetector(
                          onTap: () {
                            if(pageName == "login"){
                              context.pushNamed(Routes.signUpPage,
                                queryParameters: {"username": username.text,"password":password.text});
                            } else {
                              context.pushNamed(Routes.loginPage,
                                queryParameters: {"username": username.text,"password":password.text});
                            }},
                          child: Text(
                            " ${map[pageName]![1]}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
  }
}