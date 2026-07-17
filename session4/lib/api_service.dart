import 'package:dio/dio.dart';

class ApiService{
    final Dio apiService = Dio(BaseOptions(
        baseUrl: 'https://accessories-eshop.runasp.net/api',
    ));
    Future<Map<String, dynamic>> reciveData() async {
      try{final response= await apiService.get('/products');
      if (response.statusCode == 200){
        return response.data as Map<String, dynamic>;
      }else{throw Exception("failed ");}
      
      }
    on DioException catch (e) {
      print('Error: $e');
      throw Exception('Error');
    }

}}