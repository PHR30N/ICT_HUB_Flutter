import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/presentaion/cubit/app_theme_cubit.dart';
import 'package:session4/presentaion/cubit/app_theme_state.dart';
import 'package:session4/core/widgets/custom_social_button.dart';
import 'package:session4/core/widgets/custom_text_form_field.dart';
import 'package:session4/core/widgets/custom_transition.dart';
import 'package:session4/app/routing/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.username, required this.password});
  final String username;
  final String password;
  @override
  State<LoginPage> createState() => LoginPageState();
}
class LoginPageState extends State<LoginPage> {
  late final TextEditingController usernameController;
  late final TextEditingController passwordController;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController(text:widget.username);
    passwordController = TextEditingController(text:widget.password);
    

  }


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state) {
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
            mainAxisAlignment: MainAxisAlignment.start ,
            
            children: [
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
                      Form(
                        key: formKey,
                        child: Column(
                        children: [
                          CustomTextFormField(hintText: "Username", controller: usernameController, button: false, suffixIcon: IconButton(onPressed: () {}, icon: const Icon(Icons.visibility)), borderColor: borderColor ),
                          Container(height: 20),
                          CustomTextFormField(hintText: "Password", controller: passwordController, button: true, suffixIcon: IconButton(onPressed: () {}, icon: const Icon(Icons.visibility)), borderColor: borderColor ),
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
                            context.pushNamed(Routes.homePage,
                              queryParameters: {"username": usernameController.text,
                              "password":passwordController.text});
                              }
                              },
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
                          CustomSocialButton(
                            image: 'image2.png',
                            borderColor: borderColor,
                          ),
                          const SizedBox(width: 20), 
                          CustomSocialButton(
                            image: 'image3.png', 
                            borderColor: borderColor,
                          ),
                          const SizedBox(width: 20),
                          CustomSocialButton(
                            image: 'image4.png', 
                            borderColor: borderColor,
                          ),
                        ],
                      ),
          
                      Container(height: 50),
                      
                      CustomTransition(username: usernameController,password:passwordController, pageName: "login"), 
                      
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