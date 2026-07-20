import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/core/network/api_service.dart';
import 'package:session4/presentaion/cubit/home_cubit.dart';
import 'package:session4/presentaion/cubit/home_state.dart';
import 'package:session4/app/routing/routes.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key,});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  final ApiService apiService = ApiService();
  

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getProducts();

  }

  @override
  Widget build(BuildContext context) {
    // return BlocBuilder<AppThemeCubit, AppThemeState>(
    //   builder: (context, state){
        // Color borderColor = state.isDark ? Colors.white : Colors.black;
        return Scaffold(
          appBar: AppBar(centerTitle: true,
            title: const Text('Home Page'),
            // actions: [
            //   Switch(value: state.isDark, onChanged: (value){context.read<AppThemeCubit>().toggleTheme();}),
            // ],
            
          ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch(state){
            GetProductsLoadingState() => const Center(child: CircularProgressIndicator()),
            GetProductsFailureState(:final message) => Center(child: Text(message)),
            GetProductsSuccessState(: final response)=>
            ListView.builder(
              itemCount: response.items.length,
              itemBuilder: (context, index) {
                final data = response.items[index];
                return InkWell(
                  onTap: (){
                    log(data.id);
                    context.pushNamed(Routes.productDetailsPage,queryParameters: {"id":data.id});
                  },
                  child: Container(
                    margin: const EdgeInsets.all(6),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[850],
                        borderRadius: BorderRadius.circular(15),
                        // border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        data.coverPictureUrl,
                        width: 90,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.name,
                                  style: const TextStyle(
                                    color: Colors.yellowAccent,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  data.description ,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  data.productCode ,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "\$${data.price.toString()}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            _=> const SizedBox.shrink(),
          };
          /*
          return Center(
            child: Column(
              children: [
                       Expanded(
                        child:FutureBuilder<ProductResponse>(
                        future: apiService.getProducts(),
                        builder:(context,snapshot){
                          if(snapshot.connectionState == ConnectionState.waiting){
                            return Center(child: const CircularProgressIndicator());
                          }
                          final List<dynamic> dataList = snapshot.data?.items  ?? [];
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
                                    // border: Border.all(color: borderColor),
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.network(
                                        data.coverPictureUrl,
                                        width: 100,
                                        height: 120,
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              data.name,
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              data.description ,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              data.productCode ,
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              "\$${data.price?.toString()}",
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
              );*/
        }
      ),
        // );
      // },
    );
  }
}