import 'package:flutter/widgets.dart';
import 'package:news_app/api/Api_manager.dart';
import 'package:news_app/api/model/News.dart';

class NewsViewModel extends ChangeNotifier {
  String? errorMessage;
  bool ?isLoading;
  List<News>?newsList;


  void getNewsBySource(String sourceId)async{

    try{
      isLoading =true;
      var response=await  ApiManager.getNewsBySourcsId(sourceId);
      isLoading= false;
      notifyListeners();
      if(response?.status=='ok'){
        newsList =response?.articles;
      }else{
        isLoading= false;
        errorMessage= response?.message;
        notifyListeners();
      }

    }catch(e){
      isLoading= false;
      errorMessage ='Something went wrong';
      notifyListeners();

    }





  }

}