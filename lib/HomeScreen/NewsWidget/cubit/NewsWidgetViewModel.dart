import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/HomeScreen/NewsWidget/cubit/NewsState.dart';
import 'package:news_app/api/Api_manager.dart';

class NewsWidgetViewModel extends Cubit<NewsState>{
  NewsWidgetViewModel():super(NewsLoadingState());



  void getNews(String sourceId)async{
    try{
      emit(NewsLoadingState());
      var response=  await ApiManager.getNewsBySourcsId(sourceId);
      if(response?.status== 'error'){
        emit(NewsErrorState(errorMessage: response!.message!));
        return;
      }
      if(response?.status=='ok'){
        emit(NewsSuccessState(newsList: response!.articles!));

      }

    }catch(e){
      emit(NewsErrorState(errorMessage: e.toString()));

    }

  }

}