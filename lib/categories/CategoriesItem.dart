import 'package:flutter/material.dart';
import 'package:news_app/categories/model/categoryModel.dart';

class CategoriesItem extends StatelessWidget {
  NewsCategory category;
  final int index;
   CategoriesItem({super.key,required this.category,required this.index});


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:BoxDecoration(
        color: category.color,
       borderRadius: BorderRadius.only(
         topLeft: Radius.circular(25),
         topRight: Radius.circular(25),
           bottomLeft:Radius.circular(index%2==0?25:0),
           bottomRight: Radius.circular(index%2==0?0:25)
       )

      ) ,

      padding: EdgeInsets.all(8),
      child: Column(
        children: [
          Image.asset(category.imgPath,
            height: MediaQuery.of(context).size.height*.15,),
          Text(category.title)
        ],
      ),
    );
  }
}
