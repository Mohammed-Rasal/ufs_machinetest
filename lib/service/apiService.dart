import 'package:dio/dio.dart';
import 'package:ufs_machinetest/model/Product.dart';
import 'package:ufs_machinetest/service/dioClient.dart';

class ApiService{

  late Dio dio;

  ApiService(){
    dio = DioClient().dio;
  }


  Future<List<Product>?> fetchProduct() async {
    try{
      var response = await dio.get("/products");

      if(response.statusCode==200){
        List data = response.data;
        return data.map((e)=>Product.fromJson(e)).toList();

      }
      throw Exception("failed to load");
    }
    on DioException catch(e){
      throw Exception(e);
    }
  }


}