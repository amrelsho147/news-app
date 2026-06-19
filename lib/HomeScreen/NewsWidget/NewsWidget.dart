import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/Extension.dart';
import 'package:news_app/api/model/News.dart';

class Newswidget extends StatelessWidget {
  News ?news;
   Newswidget({super.key,this.news});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              width: double.infinity,
              height: 230,
              fit:  BoxFit.cover,
              imageUrl: news?.urlToImage??'',
              progressIndicatorBuilder: (context, url, downloadProgress) =>
                  Center(child: CircularProgressIndicator(value: downloadProgress.progress)),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
          Text(news?.author??'',style: TextStyle(fontSize: 10)),
          Text(news?.title??'',style: TextStyle(fontSize: 14),),
          Text(news?.publishedAt?.formatNewsDate()??'',
          textAlign: TextAlign.end,),

        ],
      ),
    );
  }
}
