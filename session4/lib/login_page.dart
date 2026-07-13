import 'package:flutter/material.dart';
import 'package:session4/custom_social_button.dart';
import 'package:session4/custom_text_form_field.dart';
import 'package:flutter/gestures.dart';

class login_page extends StatefulWidget {
  const login_page({super.key});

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
    email_controller = TextEditingController();
    password_controller = TextEditingController();

  }

  @override
  void dispose() {
    email_controller.dispose();
    password_controller.dispose();
    super.dispose();
  }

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
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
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
                    const Text("Welcome back!",style: TextStyle(color: Colors.white,fontSize: 30),),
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
                        print("All fields are valid!");
                      } else {
                        print("Validation failed");
                      }}, label: Text("Login",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white),),)),
                    Container(height: 20),
                    Row(children: [Expanded(child: Divider(color: Colors.grey,)),
                    Padding(padding: EdgeInsets.all(8),child: Text("or",style: TextStyle(color: Colors.grey, fontSize: 18),),),
                    Expanded(child: Divider(color: Colors.grey,)),
                    ],
                    ),
                    Container(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        custom_social_button(
                          image: 'image2.png', 
                        ),
                        const SizedBox(width: 20), // Spacing between buttons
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

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account? ",style: TextStyle(color: Colors.grey),),
                        RichText(text: TextSpan(
                            text: "Sign up",
                            style: const TextStyle(
                            color: Colors.white, // Make it look like a link
                            fontWeight: FontWeight.bold,
                          ),
                          ),
                          ),
                      ],
                    ),  
                    
                  ],
                ),
            ),
          ],
        ),
      ),
    );
  }
}