import 'package:flutter/material.dart';
import 'package:kc_app/components/reusable_future_builder.dart';
import 'package:kc_app/models/food_category.dart';
import 'package:kc_app/pages/food_categories/food_categories_form.dart';
import 'package:kc_app/repositories/food_category_repository.dart';

class FoodCategoriesPage extends StatefulWidget {
  const FoodCategoriesPage({super.key});

  @override
  State<FoodCategoriesPage> createState() => _FoodCategoriesState();
}

class _FoodCategoriesState extends State<FoodCategoriesPage> {
  final FoodCategoryRepository _foodCategoryRepository =
      FoodCategoryRepository();
  late Future<List<FoodCategory>> _foodCategories;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  void _loadCategories() {
    _foodCategories = _foodCategoryRepository.getAll();
  }

  void _onAdd() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FoodCategoryForm()),
    ).then((value) {
      if (value) setState(_loadCategories);
    });
  }

  void _onDelete(int id) async {
    final result = await _foodCategoryRepository.delete(id);
    if (result) setState(_loadCategories);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReusableFutureBuilder<List<FoodCategory>>(
        future: _foodCategories,
        onError: (error) {
          return Center(child: Text('An error occured'));
        },
        onData: (categories) {
          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories.elementAt(index);
              return ListTile(
                title: Text(category.name),
                subtitle: Text(category.description),
                trailing: IconButton(
                  onPressed: () => _onDelete(category.id!),
                  icon: Icon(Icons.delete),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
