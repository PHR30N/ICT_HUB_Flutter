import 'package:go_router/go_router.dart';
import 'package:session4/home_page.dart';
import 'package:session4/login_page.dart';
import 'package:session4/routes.dart';
import 'package:session4/sign_up_page.dart';

class AppRouter {
  static final appRouter = GoRouter(
    initialLocation: "/",
    routes: [GoRoute(path: "/",
    name: Routes.login_page,
    builder: (context,state){
      final password = state.uri.queryParameters["password"]??""; 
      final email = state.uri.queryParameters["email"]??""; 
    return login_page(email: email, password: password);},),
    
    
    GoRoute(path: "/${Routes.sign_up_page}",
    name: Routes.sign_up_page,
    builder: (context,state){
      final password = state.uri.queryParameters["password"]??""; 
      final email = state.uri.queryParameters["email"]??""; 
    return sign_up_page(email: email, password: password);},),
    
    GoRoute(path: "/${Routes.home_page}",
    name: Routes.home_page,
    builder: (context,state){
      final password = state.uri.queryParameters["password"]??""; 
      final email = state.uri.queryParameters["email"]??""; 
    return home_page(email: email, password: password);},),
    ],
  );
}