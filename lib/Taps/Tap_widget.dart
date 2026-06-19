import 'dart:math';

import 'package:flutter/material.dart';
import 'package:news_app/Taps/Tap_item.dart';
import 'package:news_app/api/model/Sources.dart';

import '../HomeScreen/NewsWidget/NewsListWidget.dart';

class TapWidget extends StatefulWidget {
  List<Source> source ;
     TapWidget({required this.source});

  @override
  State<TapWidget> createState() => _TapWidgetState();
}

class _TapWidgetState extends State<TapWidget> {
  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: widget.source.length??0,
        child:Column(
          children: [
            TabBar(
              tabAlignment: TabAlignment.start,
              isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                onTap: (index){
                selectedIndex=index;
                setState(() {

                });

                },
                tabs:
                 widget.source?.map((source)=>TapItem(source: source,
                     isSelected: selectedIndex==widget.source.indexOf(source))).toList()??[]),
            NewsListWidget(source: widget.source[selectedIndex],)

          ],
        )


    );
  }
}
