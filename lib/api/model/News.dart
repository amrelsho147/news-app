import 'package:news_app/api/model/Sources.dart';


/// source : {"id":"al-jazeera-english","name":"Al Jazeera English"}
/// author : "Al Jazeera"
/// title : "Qatar net late goal against Swiss to secure historic first World Cup point - Al Jazeera"
/// description : "Asian Cup holders Qatar level in injury time to draw 1-1 with Switzerland in World Cup 2026 opening game."
/// url : "https://www.aljazeera.com/sports/2026/6/13/qatar-net-dramatic-late-goal-to-draw-world-cup-opener-against-switzerland"
/// urlToImage : "https://www.aljazeera.com/wp-content/uploads/2026/06/AFP__20260613__2281440094__v1__MidRes__QatarVSwitzerlandGroupBFifaWorldCup2026-1781385744.jpg?resize=1200%2C630"
/// publishedAt : "2026-06-13T21:33:45Z"
/// content : "Boualem Khoukhi scored an equalising goal on a header in the fourth minute of stoppage time, and Qatar spoiled a dominant day by Switzerland in a 1-1 draw in Group B of the World Cup.\r\nSeveral of the… [+2832 chars]"

class News {
  News({
      this.source, 
      this.author, 
      this.title, 
      this.description, 
      this.url, 
      this.urlToImage, 
      this.publishedAt, 
      this.content,});

  News.fromJson(dynamic json) {
    source = json['source'] != null ? Source.fromJson(json['source']) : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (source != null) {
      map['source'] = source?.toJson();
    }
    map['author'] = author;
    map['title'] = title;
    map['description'] = description;
    map['url'] = url;
    map['urlToImage'] = urlToImage;
    map['publishedAt'] = publishedAt;
    map['content'] = content;
    return map;
  }

}