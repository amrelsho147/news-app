import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/HomeScreen/HomeScreen.dart';
typedef OnclickSideMenu = void Function(SideMenuItemsEnum);
class Homedrawer extends StatelessWidget {
  OnclickSideMenu onclickSideMenu;
   Homedrawer({super.key,required this.onclickSideMenu});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
           Container(
             width: double.infinity,
              color: Colors.green,
              child: Padding(padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*.05)
                  ,child: Text('News App!',textAlign: TextAlign.center,style: TextStyle(color: Colors.white,fontSize: 23,fontWeight: FontWeight.bold),)),
            ),
          InkWell(
            onTap: (){
              onclickSideMenu(SideMenuItemsEnum.categories);
            },
            child: Padding(padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(Icons.list,size: 30,),
                  SizedBox(width: 10,),
                  Text('Categories',style: TextStyle(fontSize:24,fontWeight: FontWeight.w400 ),)
                ],
              ),
            ),
          ),
          InkWell(
            onTap: (){
              onclickSideMenu(SideMenuItemsEnum.settings);

            },
            child: Padding(padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(Icons.settings,size: 30,),
                  SizedBox(width: 10,),
                  Text('Settings',style: TextStyle(fontSize:24,fontWeight: FontWeight.w400 ,),)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
