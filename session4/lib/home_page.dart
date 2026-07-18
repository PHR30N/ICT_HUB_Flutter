import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session4/api_service.dart';
import 'package:session4/app_theme_cubit.dart';
import 'package:session4/app_theme_state.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.username, required this.password});
  final String username;
  final String password;
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  final ApiService apiService = ApiService();
  

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.username);
    emailController = TextEditingController();
    passwordController = TextEditingController();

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
        child: Column(
          children: [
                   Expanded(
                    child:FutureBuilder<Map<String,dynamic>>(
                    future: apiService.reciveData(),
                    builder:(context,snapshot){
                      if(snapshot.connectionState == ConnectionState.waiting){
                        return Center(child: const CircularProgressIndicator());
                      }
                      final List<dynamic> dataList = snapshot.data?['items'] ?? [];
                      if(dataList.isEmpty){
                        return Center(child: Text("The server is empty"));
                      }
                      return ListView.builder(
                        itemCount:dataList.length,
                        itemBuilder: (context,index){
                          final data = dataList[index];
                          return Container(
                            margin: const EdgeInsets.all(6),
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[850],
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: borderColor),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.network(
                                    data['coverPictureUrl'] ?? '',
                                    width: 100,
                                    height: 120,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data['name'] ??"",
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          data['description'] ??"",
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          data['productCode'] ?? "",
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          "\$${data['price']?.toString() ?? '0.00'}",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}