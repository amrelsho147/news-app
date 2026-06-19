import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/api/Api_manager.dart';
import 'package:news_app/cubit/sources_states.dart';

class CategoryDetailsViewModel extends Cubit<SourceStates>{
  CategoryDetailsViewModel():super(SourceLoadingState());

  void getSources(String catId)async{
    try{
      emit(SourceLoadingState());
      var response = await ApiManager.getSourcesByCategoryId(catId);
      if(response?.status== 'error'){
        emit(SourceErrorState(errorMessage: response!.message!));
        return ;
      }else if(response?.status=='ok'){
        emit(SourceSuccessState(sourcesList: response!.sources!));
        return;

      }
    }
    catch(e){
      emit(SourceErrorState(errorMessage: e.toString()));

    }


  }


}