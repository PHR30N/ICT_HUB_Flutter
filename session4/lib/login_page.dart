import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/app_theme_cubit.dart';
import 'package:session4/app_theme_state.dart';
import 'package:session4/custom_social_button.dart';
import 'package:session4/custom_text_form_field.dart';
import 'package:session4/custom_transition.dart';
import 'package:session4/routes.dart';

class login_page extends StatefulWidget {
  const login_page({super.key, required this.email, required this.password});
  final String email;
  final String password;
  @override
  State<login_page> createState() => _login_pageState();
}
class _login_pageState extends State<login_page> {
  late final TextEditingController email_controller;
  late final TextEditingController password_controller;
  final formKey = GlobalKey<FormState>();
  final emailKey = GlobalKey<FormState>();
  final passwordKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    email_controller = TextEditingController(text:widget.email);
    password_controller = TextEditingController(text:widget.password);

  }

  // @override
  // void dispose() {
  //   email_controller.dispose();
  //   password_controller.dispose();
  //   super.dispose();
  // }

  @override
  didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(covariant login_page oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state) {return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start ,
            
            children: [
                Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Switch(value: state.isDark, onChanged: (value){context.read<AppThemeCubit>().toggleTheme();}),
            ],
          ),
                ),
              
              Padding
              (
                padding: EdgeInsets.all(8),
                
                child:
                  Column(
                    children: [
                      Image.asset("assets/images/image1.png",
                      alignment: Alignment.topCenter,),
                      const Text("Welcome back!",style: TextStyle(fontSize: 30),),
                      Container(height: 50),
                      Form(key:emailKey,child: custom_text_form_field("Email",email_controller,false,IconButton(onPressed: () {},icon: const Icon(Icons.visibility)))),
                      Container(height: 20),
                      Form(key:passwordKey,child: custom_text_form_field("Password",password_controller,true,IconButton(onPressed: () {},icon: const Icon(Icons.visibility)))),
                      Container(height: 80),
                      Container(
                        width: 350,
                        decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10), 
                        ),
                        child: TextButton.icon(onPressed: (){if (passwordKey.currentState!.validate() && emailKey.currentState!.validate()) {
                          context.replaceNamed(Routes.home_page,
                              queryParameters: {"email": email_controller.text,
                              "password":password_controller.text});}},
                              label: Text("Login",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),))
                        ,
                      Container(height: 20),
                      Row(children: [Expanded(child: Divider(
                        )),
                      Padding(padding: EdgeInsets.all(8),child: Text("or",
                      style: TextStyle(
                        fontSize: 18),),),
                      Expanded(child: Divider(
                        )),
                      ],
                      ),
                      Container(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          custom_social_button(
                            image: 'image2.png', 
                          ),
                          const SizedBox(width: 20), 
                          custom_social_button(
                            image: 'image3.png', 
                          ),
                          const SizedBox(width: 20),
                          custom_social_button(
                            image: 'image4.png', 
                          ),
                        ],
                      ),
          
                      Container(height: 50),
                      
                      custom_transition(email: email_controller,password:password_controller, page_name: "login"), 
                      
                    ],
                  ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  );
  }
  }