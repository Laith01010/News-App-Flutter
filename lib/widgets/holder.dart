// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:news_app12/models/article_model.dart';
// import 'package:news_app12/services/news_services.dart';
// import 'package:news_app12/widgets/news_tile.dart';

// class NewsListView extends StatefulWidget {
//   const NewsListView({super.key});

//   @override
//   State<NewsListView> createState() => _NewsListViewState();
// }

// class _NewsListViewState extends State<NewsListView> {
//   List<ArticleModel> articles = [];

//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     getGeneralNews();
//   }

//   Future<void> getGeneralNews() async {
//     articles = await NewsServices(Dio()).getSportsNews();
//     isLoading = false;
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return isLoading
//         ? SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()))
//         : SliverList(
//             delegate: SliverChildBuilderDelegate((context, index) {
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 22),
//                 child: NewsTile(articleModel: articles[index]),
//               );
//             }, childCount: articles.length),
//           );
//   }
// }
