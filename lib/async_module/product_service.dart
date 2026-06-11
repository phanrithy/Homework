import'package:http/http.dart' as http; 
import 'product_model.dart';
import 'package:flutter/foundation.dart';
class Product {
  Future<List<ProductModel>> search(String title) async{

    if(title.isEmpty){
      return [];
    }
    try {
      final url = "https://api.escuelajs.co/api/v1/products/?title=$title";
      http.Response res = await http.get(Uri.parse(url));
      if(res.statusCode == 200){
        // List list = jsonDecode(res.body);
        // List<Map<String, dynamic>> results = list.map((x) => x as Map<String, dynamic>).toList();
      
        return compute(productModelFromJson, res.body);
      } else {
        throw Exception("Error status code ${res.statusCode}");

      }


    } catch (e) {
      throw Exception("Error status code :  ${e.toString()}");


    
    }
  }
  Future<List<ProductModel>> readApi() async{
    try {
      final url = "https://api.escuelajs.co/api/v1/products";
      http.Response res = await http.get(Uri.parse(url));
      if(res.statusCode == 200){
        // List list = jsonDecode(res.body);
        // List<Map<String, dynamic>> results = list.map((x) => x as Map<String, dynamic>).toList();
      
        return compute(productModelFromJson, res.body);
      } else {
        throw Exception("Error status code ${res.statusCode}");

      }
       } catch (e) {
      throw Exception("Error status code :  ${e.toString()}");


    
    

  
       }
     }

 
}