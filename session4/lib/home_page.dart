import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session4/app_theme_cubit.dart';
import 'package:session4/app_theme_state.dart';



class home_page extends StatefulWidget {
  const home_page({super.key, required this.email, required this.password});
  final String email;
  final String password;
  @override
  State<home_page> createState() => _home_pageState();
}
class _home_pageState extends State<home_page> {
  late final TextEditingController name_controller;
  late final TextEditingController email_controller;
  late final TextEditingController password_controller;
  

  @override
  void initState() {
    super.initState();
    name_controller = TextEditingController();
    email_controller = TextEditingController(text: widget.email);
    password_controller = TextEditingController();

  }

  @override
  didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(covariant home_page oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state){
        return Scaffold(
      body: Center(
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
                    const Text("Home Page!",style: TextStyle(fontSize: 30),),
                      Text("Welcome ${widget.email}!",style: TextStyle(fontSize: 20),),
                   
            ],
        ),
      ),
    );
  }
  );
  }
  }