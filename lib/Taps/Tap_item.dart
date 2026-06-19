import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/Theme/MyTheme.dart';
import 'package:news_app/api/model/Sources.dart';

class TapItem extends StatelessWidget {
  bool isSelected;
 final Source source;
   TapItem({required this.source,required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(

      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all( 10),
      decoration: BoxDecoration(
        color: isSelected?AppColors.primaryLightColor:Colors.transparent,
        borderRadius: BorderRadius.circular(26),
            border: Border.all(width: 1,
            color: AppColors.primaryLightColor
            ),


      ),
      child: Text(source.name??'',style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: isSelected?AppColors.whiteColor:AppColors.primaryLightColor
      ),),
    );
  }
}
