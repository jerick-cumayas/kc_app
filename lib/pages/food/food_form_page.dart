import 'package:flutter/material.dart';
import 'package:kc_app/components/form_components.dart';
import 'package:kc_app/components/reusable_future_builder.dart';
import 'package:kc_app/models/food.dart';
import 'package:kc_app/models/food_category.dart';
import 'package:kc_app/repositories/food_category_repository.dart';
import 'package:kc_app/repositories/food_repository.dart';

class FoodFormPage extends StatefulWidget {
  final Food? food;
  const FoodFormPage({super.key, this.food});

  @override
  State<FoodFormPage> createState() => _FoodFormPageState();
}

class _FoodFormPageState extends State<FoodFormPage> {
  final FoodCategoryRepository _foodCategoryRepository =
      FoodCategoryRepository();
  final FoodRepository _foodRepository = FoodRepository();
  final _formKey = GlobalKey<FormState>();

  late Food _formData;
  late Future<List<FoodCategory>> _foodCategories;

  void _loadFoodCategories() async {
    _foodCategories = _foodCategoryRepository.getAll();
  }

  void _saveFood() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    bool success = (widget.food == null)
        ? await _foodRepository.insert(_formData)
        : await _foodRepository.update(_formData);

    if (!mounted) return;

    if (success) {
      print("Successfully added food.");
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Failed to save food.")));
    }
  }

  @override
  void initState() {
    super.initState();
    _loadFoodCategories();
    _formData =
        widget.food ??
        Food(
          name: '',
          description: '',
          category: FoodCategory(name: '', description: ''),
          price: 0,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReusableFutureBuilder(
        future: _foodCategories,
        onData: (categories) {
          return Padding(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  CustomTextFormField(
                    label: 'Food Name',
                    initialValue: _formData.name,
                    onSaved: (val) => _formData = _formData.copyWith(name: val),
                    validator: (val) =>
                        val!.isEmpty ? 'Enter first name' : null,
                  ),

                  CustomTextFormField(
                    label: 'Food Description',
                    initialValue: _formData.description,
                    onSaved: (val) =>
                        _formData = _formData.copyWith(description: val),
                    validator: (val) =>
                        val!.isEmpty ? 'Enter middle name' : null,
                  ),

                  DropdownMenu<FoodCategory>(
                    initialSelection: categories[0],
                    dropdownMenuEntries: [
                      for (var category in categories)
                        DropdownMenuEntry(
                          label: category.name,
                          value: category,
                        ),
                    ],
                    onSelected: (FoodCategory? selectedCategory) {
                      setState(() {
                        _formData = _formData.copyWith(
                          category: selectedCategory,
                        );
                      });
                    },
                  ),

                  CustomTextFormField(
                    label: 'Price',
                    initialValue: _formData.description,
                    onSaved: (val) =>
                        _formData = _formData.copyWith(description: val),
                    validator: (val) =>
                        val!.isEmpty ? 'Enter middle name' : null,
                  ),

                  const SizedBox(height: 20),
                  ElevatedButton(onPressed: _saveFood, child: Text('Save')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
