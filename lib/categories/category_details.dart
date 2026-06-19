import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/categories/categoryDetialsViewModel.dart';
import 'package:news_app/cubit/sources_states.dart';
import 'package:provider/provider.dart';
import '../Taps/Tap_widget.dart';
import '../cubit/categorisViewModel.dart';
import 'model/categoryModel.dart';
class CategoryDetails extends StatefulWidget {
  NewsCategory category;

  CategoryDetails({required this.category});


  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();

}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getSources(widget.category.id);
  }
  CategoryDetailsViewModel viewModel =CategoryDetailsViewModel();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryDetailsViewModel,SourceStates>(
      bloc: viewModel,
        builder: (context,state){
          if(state is SourceLoadingState){
            return Center(child: CircularProgressIndicator());
            
          }else if(state is SourceErrorState){
            return Center(
                          child: Column(
                            children: [
                              Text(state.errorMessage),
                              ElevatedButton(
                                onPressed: () {
                                },
                                child: Text('Try again'),
                              ),
                            ],
                          ),
                        );
            
          }else if(state is SourceSuccessState){
            return TapWidget(source: state.sourcesList);
            
          }
          return Container();
          

        }
        );
      // return Expanded(
    //   child: ChangeNotifierProvider(
    //     create: (context) => viewModel,
    //     builder: (context, child) {
    //       return Consumer<CategoryDetViewModel>(builder: (context, viewModel, child) {
    //         if (viewModel.isLoading == true) {
    //           return Center(child: CircularProgressIndicator());
    //         } else if (viewModel.errorMessage != null) {
    //           return Center(
    //             child: Column(
    //               children: [
    //                 Text(viewModel.errorMessage!),
    //                 ElevatedButton(
    //                   onPressed: () {
    //                     viewModel.getNewsSources(widget.category.id);
    //                   },
    //                   child: Text('Try again'),
    //                 ),
    //               ],
    //             ),
    //           );
    //         }
    //         return TapWidget(source: viewModel.sourcesList!);
    //
    //       },);
    //     },
    //   ),
    // );
    // return FutureBuilder<SourcesResponse?>(
    //   future: ApiManager.getSourcesByCategoryId(widget.category.id),
    //   builder: (context, snapshot) {
    //     if (snapshot.hasError) {
    //       return Center(
    //         child: Column(
    //           children: [
    //             Text('something went wrong'),
    //             ElevatedButton(
    //               onPressed: () {},
    //               child: Text('Try again'),
    //             ),
    //           ],
    //         ),
    //       );
    //     }
    //
    //     if (snapshot.connectionState == ConnectionState.waiting) {
    //       return Center(
    //         child: CircularProgressIndicator(),
    //       );
    //     }
    //
    //     var sourceList = snapshot.data!.sources;
    //     return TapWidget(source: sourceList!);
    //   },
    // );
  }
}
