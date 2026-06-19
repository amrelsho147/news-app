import 'package:flutter/material.dart';
import 'package:news_app/HomeScreen/HomeDrawer.dart';
import 'package:news_app/categories/CategoryFragment.dart';
import 'package:news_app/categories/category_details.dart';
import 'package:news_app/categories/model/categoryModel.dart';

import '../settings/settings.dart';

class Homescreen extends StatefulWidget {
  static const String routeName = 'homeScreen';
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.white,
          child: Image.asset(
            'assets/pattern.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Scaffold(
          body:
          selectedSideMenu==SideMenuItemsEnum.settings? Settings():selectedCategory==null?
          CategoryFragment(onClickCategory:onCategoryClick,):
              CategoryDetails(category: selectedCategory!,)
         ,
          drawer: Homedrawer(onclickSideMenu: onSideMenuClick,),
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text('Home Screen'),
            backgroundColor: Colors.green,
            centerTitle: true,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.vertical(
                bottom: Radius.circular(36),
              ),
            ),
          ),
        ),
      ],
    );
  }

SideMenuItemsEnum selectedSideMenu=SideMenuItemsEnum.categories;
  NewsCategory ?selectedCategory;


  void onSideMenuClick(SideMenuItemsEnum newSideMenuItem){
    setState(() {
      selectedSideMenu=newSideMenuItem;
      Navigator.pop(context);
      selectedCategory=null;

    });
  }
  void onCategoryClick(NewsCategory newCategory){
    setState(() {
     selectedCategory =newCategory;
    });



  }
}
enum SideMenuItemsEnum{
  categories,
  settings
}