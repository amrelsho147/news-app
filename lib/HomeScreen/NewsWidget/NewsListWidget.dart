import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/HomeScreen/NewsWidget/NewsViewModel.dart';
import 'package:news_app/HomeScreen/NewsWidget/NewsWidget.dart';
import 'package:news_app/HomeScreen/NewsWidget/cubit/NewsState.dart';
import 'package:news_app/HomeScreen/NewsWidget/cubit/NewsWidgetViewModel.dart';
import 'package:news_app/api/model/Sources.dart';
import 'package:provider/provider.dart';

class NewsListWidget extends StatefulWidget {
  Source source;

  NewsListWidget({super.key, required this.source});

  @override
  State<NewsListWidget> createState() => _NewsListWidgetState();
}

class _NewsListWidgetState extends State<NewsListWidget> {
  NewsWidgetViewModel viewModel = NewsWidgetViewModel();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getNews(widget.source.id??'');

  }
  @override
  void didUpdateWidget(covariant NewsListWidget oldWidget) {
    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
    if(oldWidget.source != widget.source){
      viewModel.getNews(widget.source.id??'');


    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsWidgetViewModel,NewsState>(
      bloc: viewModel,
      builder: (context,state){
      if(state is NewsLoadingState){
        return Center(child: CircularProgressIndicator());
      }else if(state is NewsErrorState){
        return Center(
                    child: Column(
                      children: [
                        Text( state.errorMessage),
                        ElevatedButton(
                          onPressed: () {
                            viewModel.getNews(widget.source.id??'');
                          },
                          child: Text('Try again'),
                        ),
                      ],
                    ),
                  );

      }else if(state is NewsSuccessState){
        var NewsList = state.newsList;
        return Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return Newswidget(news: NewsList[index]);
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                    itemCount: NewsList.length,
                  ),
                );
              }return Container();},

          );

      }


    }
    // return ChangeNotifierProvider(
    //   create: (context) => viewModel,
    //   builder: (context, child) {
    //     return Consumer<NewsViewModel>(builder: (context, viewModel, child) {
    //       if (viewModel.isLoading == true) {
    //         return Center(child: CircularProgressIndicator());
    //       } else if (viewModel.errorMessage != null) {
    //         return Center(
    //           child: Column(
    //             children: [
    //               Text(viewModel.errorMessage ?? ''),
    //               ElevatedButton(
    //                 onPressed: () {
    //                   viewModel.getNewsBySource(widget.source.id ?? '');
    //                 },
    //                 child: Text('Try again'),
    //               ),
    //             ],
    //           ),
    //         );
    //       }
    //       var NewsList = viewModel.newsList;
    //       return Expanded(
    //         child: ListView.separated(
    //           itemBuilder: (context, index) {
    //             return Newswidget(news: NewsList?[index]);
    //           },
    //           separatorBuilder: (context, index) => SizedBox(height: 12),
    //           itemCount: NewsList?.length ?? 0,
    //         ),
    //       );
    //     },);
    //
    //     },
    // );
    // return FutureBuilder(future: ApiManager.getNewsBySourcsId(source.id),
    //       builder:(context, snapshot) {
    //     if(snapshot.hasError){
    //       return
    //         Center(
    //           child: Column(
    //             children: [
    //               Text('something went wrong'),
    //               ElevatedButton(
    //                 onPressed: () {},
    //                 child: Text('Try again'),
    //               ),
    //             ],
    //
    //                       ),
    //         );
    //
    //     }if(snapshot.connectionState == ConnectionState.waiting){
    //       return Center(
    //         child: CircularProgressIndicator(),
    //       );
    //
    //     }
    //     var NewsList =snapshot.data?.articles;
    //     return Expanded(
    //       child: ListView.separated(itemBuilder: (context, index) {
    //         return Newswidget(news: NewsList?[index]);
    //
    //       }
    //           , separatorBuilder:(context, index)=> SizedBox(height: 12,), itemCount: NewsList?.length??0),
    //     );
    //
    //
    //       }, )
    // ;

