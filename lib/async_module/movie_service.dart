import'package:flutter/foundation.dart';
import 'movie_detail_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_7/api_key.dart';
import 'the_movie_model.dart';



class MovieService {

  final _baseUrl = "https://api.themoviedb.org/3/movie";

  Future<TheMovieModel> read() async{

    try {
      final url = "$_baseUrl/now_playing?api_key=$apikey";
      http.Response res = await http.get(Uri.parse(url));
      if(res.statusCode == 200){
        return compute(theMovieModelFromJson, res.body);
      } else {
        throw Exception("Error status code ${res.statusCode}");

    }
      }catch (e) {
      throw Exception("Error status code :  ${e.toString()}");
       }
      }
      Future<MovieDetailModel> get(String movieId) async {
        try {
          final url = "$_baseUrl/$movieId?api_key=$apikey";
          http.Response res = await http.get(Uri.parse(url));
          if(res.statusCode == 200){
            return compute(
              movieDetailModelFromJson, res.body);
          } else {
            throw Exception("Error status code ${res.statusCode}");
           }
          }catch (e) {
          throw Exception("Error :  ${e.toString()}");
        }}
      }