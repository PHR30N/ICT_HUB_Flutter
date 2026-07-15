import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/app_theme_cubit.dart';
import 'package:session4/app_theme_state.dart';
import 'package:session4/custom_text_form_field.dart';
import 'package:session4/custom_transition.dart';
import 'package:session4/routes.dart';



class sign_up_page extends StatefulWidget {
  const sign_up_page({super.key, required this.email, required this.password});
  final String email;
  final String password;
  @override
  State<sign_up_page> createState() => _sign_up_pageState();
}
class _sign_up_pageState extends State<sign_up_page> {
  late final TextEditingController name_controller;
  late final TextEditingController email_controller;
  late final TextEditingController password_controller;
  final formKey = GlobalKey<FormState>();
  final nameKey = GlobalKey<FormState>();
  final emailKey = GlobalKey<FormState>();
  final passwordKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    name_controller = TextEditingController();
    email_controller = TextEditingController(text: widget.email);
    password_controller = TextEditingController(text: widget.password);

  }

  @override
  didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(covariant sign_up_page oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state){
        return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Switch(value: state.isDark, onChanged: (value){context.read<AppThemeCubit>().toggleTheme();}),
                        ],)),
          
                        Image.asset("assets/images/image1.png",
                      alignment: Alignment.topCenter,),
                      const Text("Sign Up!",style: TextStyle(fontSize: 30),),
                        Form(key:nameKey,child: custom_text_form_field("Name",name_controller,false,IconButton(onPressed: () {},icon: const Icon(Icons.visibility)))),
                        Container(height: 20),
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
                              queryParameters: {"email": email_controller.text,"password":password_controller.text});
                          }}, 
                          label: Text("Sign Up",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),),),
                        Container(height: 20),
                        custom_transition(email: email_controller,password:password_controller, page_name: "sign up"),
                          
              ],
          ),
        ),
      ),
    );
  }
  );
  }
  }