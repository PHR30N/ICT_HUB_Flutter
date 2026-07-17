import 'package:go_router/go_router.dart';
import 'package:session4/home_page.dart';
import 'package:session4/login_page.dart';
import 'package:session4/routes.dart';
import 'package:session4/sign_up_page.dart';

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
    
    GoRoute(path: "/${Routes.homePage}",
    name: Routes.homePage,
    builder: (context,state){
      final password = state.uri.queryParameters["password"]??""; 
      final username = state.uri.queryParameters["username"]??""; 
    return HomePage(username: username , password: password);},),
    ],
  );
}