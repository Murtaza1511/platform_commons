import 'package:dio/dio.dart';

class ApiClient {
  late Dio dio;

  ApiClient() {
    dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com",
        connectTimeout: Duration(seconds: 10),
        receiveTimeout: Duration(seconds: 10),
      headers: { 'Content-Type': 'application/json' },
    ));
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

  }

  Future<Response> getRequest(String endpoint) async{
    try{
      return await dio.get(endpoint);
    }on DioException catch (e){
      throw Exception(_handleExceptionMessage(e));
    }
  }
  String _handleExceptionMessage(DioException error){
    if(error.type == DioExceptionType.receiveTimeout){
      return "Receive Timeout Exception";
    }else if(error.type == DioExceptionType.connectionTimeout){
      return "Connection Timeout Exception";
    }else {
      return "Unknown network Exception : ${error.toString()}";
    }
  }
}