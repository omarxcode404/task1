//Api
import 'package:dio/dio.dart';

class ApiService {
  final Dio dio ;
  final _baseUrl = "https://restaurant-project-kappa.vercel.app/";
  ApiService(this.dio);

  Future<Map<String,dynamic>>get({required String endpoint,required Map<String,dynamic>data}) async {
    var response = await dio.get("$_baseUrl$endpoint",data: data);
    return response.data;
  }

  Future<Map<String,dynamic>>post({required String endpoint, required Map<String, dynamic> data}) async {
    var response = await dio.post("$_baseUrl$endpoint", data: data);
    return response.data;
  }



}
