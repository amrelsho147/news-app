import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_app/categories/CategoriesItem.dart';
import 'package:news_app/categories/model/categoryModel.dart';
typedef OnClickCategory =Function(NewsCategory);
class CategoryFragment extends StatelessWidget {
  OnClickCategory onClickCategory;
   CategoryFragment({super.key,required this.onClickCategory});
   var categoriesList =NewsCategory.getCategories();


   @override
  Widget build(BuildContext context) {
    return Container(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [ Text('Pick your category \nof interest',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: Color(0xff4F5A69)),),
           SizedBox(height: 15,) ,
              Expanded(
                child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 5,mainAxisSpacing: 6),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: (){
                          onClickCategory(categoriesList[index]);
                        },
                          child: CategoriesItem(category: categoriesList[index],index: index,));

                    },
                 itemCount:categoriesList.length,
                ),
              )]
            ),
          ),
    );
  }
}
