import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/HomeScreen/NewsWidget/NewsWidget.dart';
import 'package:news_app/api/Api_manager.dart';
import 'package:news_app/api/model/Sources.dart';

class NewsListWidget extends StatelessWidget {
  Source source;
   NewsListWidget({super.key,required this.source});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: ApiManager.getNewsBySourcsId(source.id),
          builder:(context, snapshot) {
        if(snapshot.hasError){
          return
            Center(
              child: Column(
                children: [
                  Text('something went wrong'),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Try again'),
                  ),
                ],

                          ),
            );

        }if(snapshot.connectionState == ConnectionState.waiting){
          return Center(
            child: CircularProgressIndicator(),
          );

        }
        var NewsList =snapshot.data?.articles;
        return Expanded(
          child: ListView.separated(itemBuilder: (context, index) {
            return Newswidget(news: NewsList?[index]);

          }
              , separatorBuilder:(context, index)=> SizedBox(height: 12,), itemCount: NewsList?.length??0),
        );


          }, )
    ;
  }
}
