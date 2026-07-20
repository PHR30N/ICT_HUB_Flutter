import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:session4/core/network/api_service.dart';
import 'package:session4/presentaion/cubit/home_cubit.dart';
import 'package:session4/presentaion/screen/home_page.dart';
import 'package:session4/presentaion/screen/login_page.dart';
import 'package:session4/presentaion/screen/products_details_page.dart';
import 'package:session4/app/routing/routes.dart';
import 'package:session4/presentaion/screen/sign_up_page.dart';

class AppRouter {
  static final appRouter = GoRouter(
    initialLocation: "/",
    routes: [GoRoute(path: "/",
    name: Routes.loginPage,
    builder: (context,state){
      final password = state.uri.queryParameters["password"]??""; 
      final username = state.uri.queryParameters["username"]??""; 
    return LoginPage(username: username, password: password);},),
    
    
    GoRoute(path: "/${Routes.signUpPage}",
    name: Routes.signUpPage,
    builder: (context,state){
      final password = state.uri.queryParameters["password"]??""; 
      final username = state.uri.queryParameters["username"]??""; 
    return SignUpPage(username: username, password: password);},),
    ShellRoute(
      builder: (context,state,child){
        return BlocProvider(
          create: (context)=>HomeCubit(apiService: ApiService()),
          child: child,
        );
      },
      routes: [
    GoRoute(path: "/${Routes.homePage}",
    name: Routes.homePage,
    builder: (context,state){
    return HomePage();
    },
    ),
    GoRoute(path: "/${Routes.productDetailsPage}",
    name: Routes.productDetailsPage,
    builder: (context,state){
    return ProductsDetailsPage(id: state.uri.queryParameters["id"] ?? "");
    },
    ),
    ],
    ),


    ]
  );
}