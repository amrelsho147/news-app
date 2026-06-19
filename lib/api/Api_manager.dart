import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:news_app/api/endPoints.dart';
import 'package:news_app/api/model/responses/NewsRespons.dart';
import 'package:news_app/api/model/responses/SourcesResponse.dart';

class ApiManager{


 static Future<SourcesResponse?> getSourcesByCategoryId(String catId)async {
   print("Category Id = $catId");
   var prams = {
     'apiKey': Endpoints.Api_key,
     'category':catId.trim()
   };

   var url = Uri.https(Endpoints.BAS_URL, Endpoints.SOURCES, prams);
   print("URL = $url");
   try {
     var response = await http.get(url);

     print("Response = ${response.body}");
     var json = jsonDecode(response.body);

       var sourcesResponse = SourcesResponse.fromJson(json);
       return sourcesResponse;

   } on SocketException {

   } on HttpException {

   } on FormatException {

   }

 }
 static  Future<NewsResponse?>getNewsBySourcsId(sourseId)async{
  var prams = {
    'apiKey': Endpoints.Api_key,
    'sources':sourseId};

   var url= Uri.https(Endpoints.BAS_URL,Endpoints.News,prams);
   var response = await http.get(url);
     var json=jsonDecode(response.body);
     var newsResponse= NewsResponse.fromJson(json);
     print("json:$json");
     return newsResponse;


 }



}
