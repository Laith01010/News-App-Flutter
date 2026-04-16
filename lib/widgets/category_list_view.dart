import 'package:flutter/material.dart';
import 'package:news_app12/row.dart';
import 'package:news_app12/widgets/Category_Card.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key, required this.array});

  final List<First> array;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        itemCount: array.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, index) {
          return CategoryCard(category: array[index]);
        },
      ),
    );
  }
}
