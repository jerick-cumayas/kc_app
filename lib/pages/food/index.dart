import 'package:flutter/material.dart';
import 'package:kc_app/components/reusable_future_builder.dart';
import 'package:kc_app/models/food.dart';
import 'package:kc_app/pages/food/food_form_page.dart';
import 'package:kc_app/repositories/food_repository.dart';

class FoodPage extends StatefulWidget {
  const FoodPage({super.key});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  final FoodRepository _foodRepository = FoodRepository();
  late Future<List<Food>> _foods;

  void _loadFoods() {
    _foods = _foodRepository.getAll();
  }

  void _onDelete(int id) async {
    final result = await _foodRepository.delete(id);
    if (result) setState(_loadFoods);
  }

  void _onAdd() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FoodFormPage()),
    ).then((value) {
      if (value) setState(_loadFoods);
    });
  }

  @override
  void initState() {
    super.initState();
    _loadFoods();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReusableFutureBuilder(
        future: _foods,
        onData: (foods) {
          return ListView.builder(
            itemCount: foods.length,
            itemBuilder: (context, index) {
              Food food = foods.elementAt(index);
              return ListTile(
                leading: Text("${index + 1}"),
                title: Text(food.name),
                subtitle: Text(food.description),
                trailing: IconButton(
                  onPressed: () => _onDelete(food.id!),
                  icon: Icon(Icons.delete),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAdd,
        child: Icon(Icons.add),
      ),
    );
  }
}
