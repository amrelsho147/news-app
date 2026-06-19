import 'package:flutter/material.dart';

import '../Taps/Tap_widget.dart';
import '../api/Api_manager.dart';
import '../api/model/responses/SourcesResponse.dart';
import 'model/categoryModel.dart';

class CategoryDetails extends StatefulWidget {
  NewsCategory category;

  CategoryDetails({required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse?>(
      future: ApiManager.getSourcesByCategoryId(widget.category.id),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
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
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        var sourceList = snapshot.data!.sources;
        print("Sources Count = ${sourceList?.length}");
        return TapWidget(source: sourceList!);
      },
    );
  }
}
