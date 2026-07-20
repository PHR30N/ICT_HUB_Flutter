import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/presentaion/cubit/app_theme_cubit.dart';
import 'package:session4/presentaion/cubit/app_theme_state.dart';
import 'package:session4/core/widgets/custom_text_form_field.dart';
import 'package:session4/core/widgets/custom_transition.dart';
import 'package:session4/app/routing/routes.dart';



class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key, required this.username, required this.password});
  final String username;
  final String password;
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}
class _SignUpPageState extends State<SignUpPage> {
  late final TextEditingController usernameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController(text: widget.username);
    emailController = TextEditingController();
    passwordController = TextEditingController(text: widget.password);

  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state){
        Color borderColor = state.isDark ? Colors.white : Colors.black;
        return Scaffold(
          appBar: AppBar(
            title: const Text('E-commerce App'),
            actions: [
              Switch(value: state.isDark, onChanged: (value){context.read<AppThemeCubit>().toggleTheme();}),
            ],
          ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
                        Image.asset("assets/images/image1.png",
                      alignment: Alignment.topCenter,),
                      const Text("Sign Up!",style: TextStyle(fontSize: 30),),
                      Form(
                        key: formKey,
                        child: Column(
                        children: [
                          CustomTextFormField(hintText: "Name", controller: usernameController, button: false, suffixIcon: IconButton(onPressed: () {}, icon: const Icon(Icons.visibility)), borderColor: borderColor),
                          Container(height: 20),
                          CustomTextFormField(hintText: "Email", controller: emailController, button: false, suffixIcon: IconButton(onPressed: () {}, icon: const Icon(Icons.visibility)), borderColor: borderColor),
                          Container(height: 20),
                          CustomTextFormField(hintText: "Password", controller: passwordController, button: true, suffixIcon: IconButton(onPressed: () {}, icon: const Icon(Icons.visibility)), borderColor: borderColor)
                      ],
                      )),
                        Container(height: 80),
                        Container(
                          width: 350,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                          borderRadius: BorderRadius.circular(10), 
                          ),
                          child: TextButton.icon(onPressed: (){
                            if (formKey.currentState!.validate()) {
                            context.replaceNamed(Routes.homePage,
                              queryParameters: {"username": usernameController.text,"password":passwordController.text});
                          }
                          }, 
                          label: Text("Sign Up",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),),),
                        Container(height: 20),
                        CustomTransition(username: emailController,password:passwordController, pageName: "sign up"),
                          
              ],
          ),
        ),
      ),
    );
  }
  );
  }
  }