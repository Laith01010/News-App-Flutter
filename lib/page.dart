import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app12/models/article_model.dart';
import 'package:news_app12/row.dart';
import 'package:news_app12/services/news_services.dart';
import 'package:news_app12/widgets/category_list_view.dart';
import 'package:news_app12/widgets/news_list_view.dart';
import 'package:news_app12/widgets/news_list_view_builder.dart';

class Page1 extends StatelessWidget {
  Page1({super.key});

  final List<First> array = [
    First(text: 'Sports', image: 'assets/sports.avif'),
    First(text: 'Business', image: 'assets/business.avif'),
    First(text: 'Entertainment', image: 'assets/entertaiment.avif'),
    First(text: 'Health', image: 'assets/health.avif'),
    First(text: 'Science', image: 'assets/science.avif'),
    First(text: 'Technology', image: 'assets/technology.jpeg'),
    First(text: 'General', image: 'assets/general.avif'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('News', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              'Cloud',
              style: TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CategoryListView(array: array)),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            NewsListViewBuilder(category: 'general'),
          ],
        ),
      ),
    );
  }
}
