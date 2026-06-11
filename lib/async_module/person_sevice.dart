import'package:flutter/foundation.dart';
import 'the_person_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_7/api_key.dart';
import 'person_detail_model.dart';






class PersonService {

  final _baseUrl = "https://api.themoviedb.org/3/person/popular";
  
  

  Future<ThePersonModel> read() async{

    try {
      final url = Uri.parse(
  "https://api.themoviedb.org/3/person/popular?api_key=$apikey",
);

http.Response res = await http.get(url);
      if(res.statusCode == 200){
        return compute(thePersonModelFromJson, res.body);
      } else {
        throw Exception("Error status code ${res.statusCode}");

    }
      }catch (e) {
      throw Exception("Error status code :  ${e.toString()}");
       }
      }
      Future<PersonDetailModel> get(String personId) async {
        try {
          final url = Uri.parse(
      "https://api.themoviedb.org/3/person/$personId?api_key=$apikey",
    );

    http.Response res = await http.get(url);
          if(res.statusCode == 200){
            return compute(
              personDetailModelFromJson, res.body);
          } else {
            throw Exception("Error status code ${res.statusCode}");
           }
          }catch (e) {
          throw Exception("Error :  ${e.toString()}");
        }}
      }