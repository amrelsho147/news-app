import 'package:flutter/cupertino.dart';
import 'package:news_app/api/Api_manager.dart';
import 'package:news_app/api/model/Sources.dart';

class CategoryDetViewModel extends ChangeNotifier {
  List<Source>?sourcesList;
  String? errorMessage;
  bool ?isLoading;
void getNewsSources(String CategoryId)async{
  try{
    isLoading = true;
    notifyListeners();
    var response= await ApiManager.getSourcesByCategoryId(CategoryId);
    isLoading=false;
    if(response?.status== 'ok'){
      sourcesList=response?.sources;
      notifyListeners();
    }else{
      errorMessage=response?.message;
    }

  }catch(e){
    isLoading=false;
    errorMessage = 'Something went wrong';
    notifyListeners();


  }




}

}