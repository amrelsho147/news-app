import 'package:flutter/material.dart';
import 'package:news_app/Theme/MyTheme.dart';

class NewsCategory {
  String id;
  String title;
  String imgPath;
  Color color;
  NewsCategory({
    required this.id,
    required this.title,
    required this.imgPath,
    required this.color,
   });
  static List<NewsCategory> getCategories() {
    return [
      NewsCategory(
        id: 'sports',
        title: 'Sports',
        imgPath: 'assets/sports.png',
        color: AppColors.redColor,
      ),
      NewsCategory(
        id: 'general',
        title: 'General',
        imgPath: 'assets/Politics.png',
        color: AppColors. darkBlueColor,
      ),
      NewsCategory(
        id: 'health',
        title: 'Health',
        imgPath: 'assets/health.png',
        color: AppColors.pinkColor,
      ),
      NewsCategory(
        id: 'business ',
        title: 'Business ',
        imgPath: 'assets/bussines.png',
        color: AppColors.brownColor,
      ),
      NewsCategory(
        id: 'entertainment',
        title: 'Entertainment',
        imgPath: 'assets/environment.png',
        color: AppColors.blueColor,
      ),
      NewsCategory(
        id: 'science',
        title: 'Science',
        imgPath: 'assets/science.png',
        color: AppColors.yellowColor,
      ),
    ];
  }
}
