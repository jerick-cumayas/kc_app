import 'package:flutter/material.dart';
import 'package:kc_app/components/form_components.dart';
import 'package:kc_app/models/food_category.dart';
import 'package:kc_app/repositories/food_category_repository.dart';

class FoodCategoryForm extends StatefulWidget {
  final FoodCategory? foodCategory;
  const FoodCategoryForm({super.key, this.foodCategory});

  @override
  State<FoodCategoryForm> createState() => _FoodCategoriesState();
}

class _FoodCategoriesState extends State<FoodCategoryForm> {
  final _formKey = GlobalKey<FormState>();
  final FoodCategoryRepository _foodCategoryRepository =
      FoodCategoryRepository();

  late FoodCategory _formData;

  @override
  void initState() {
    super.initState();
    _formData = widget.foodCategory ?? FoodCategory(name: "", description: "");
  }

  void _saveFoodCateogry() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    bool success = false;
    final result = (widget.foodCategory == null)
        ? await _foodCategoryRepository.insert(_formData)
        : await _foodCategoryRepository.update(_formData);
    success = result;

    if (!mounted) return;

    if (success) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save food category')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Food Categories')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                label: 'Name',
                initialValue: _formData.name,
                onSaved: (val) => _formData = _formData.copyWith(name: val),
                validator: (val) =>
                    val!.isEmpty ? 'Enter category name:' : null,
              ),
              CustomTextFormField(
                label: 'Description',
                initialValue: _formData.name,
                onSaved: (val) =>
                    _formData = _formData.copyWith(description: val),
                validator: (val) => val!.isEmpty ? 'Enter description:' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _saveFoodCateogry, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
