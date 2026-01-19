import 'package:flutter/material.dart';
import 'package:kc_app/pages/customer/customer_page.dart';
import 'package:kc_app/pages/dashboard.dart';
import 'package:kc_app/pages/food_categories/index.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  Widget _currentPage = const Dashboard();

  void _navigateTo(Widget page) {
    Navigator.pop(context);
    setState(() {
      _currentPage = page;
    });
  }

  Drawer get _drawer => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(child: Text('Menu')),
        ListTile(
          leading: const Icon(Icons.dashboard),
          title: const Text('Dashboard'),
          onTap: () => _navigateTo(const Dashboard()),
        ),
        ListTile(
          leading: const Icon(Icons.people),
          title: const Text('Customers'),
          onTap: () => _navigateTo(const CustomerPage()),
        ),
        ListTile(
          leading: const Icon(Icons.food_bank),
          title: const Text('Food Categories'),
          onTap: () => _navigateTo(const FoodCategoriesPage()),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kahleas Cuisine')),
      endDrawer: _drawer,
      body: _currentPage,
    );
  }
}
