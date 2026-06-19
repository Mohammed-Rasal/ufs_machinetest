import 'package:flutter/material.dart';
import 'package:ufs_machinetest/service/apiService.dart';

import '../model/Product.dart';

class ProductController extends ChangeNotifier{

  ApiService apiService = ApiService();

  bool isLoading = false;

  List<Product>? productList = [];

  List<Product> filterList = [];

  var error = "";

  Future<void> fetchData() async {
    try{
      isLoading=true;
      notifyListeners();

      productList = await apiService.fetchProduct();
      filterList=productList!;
      error="";
    }
    catch(e){
      print(e.toString());
      error=e.toString();
    }
    finally{
      isLoading=false;
      notifyListeners();
    }
  }

  void searchProduct(String query){
    if(query.isEmpty){
      filterList=productList!;
    }
    else{
      filterList = productList!.where((product){
        return product.title!.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }


}