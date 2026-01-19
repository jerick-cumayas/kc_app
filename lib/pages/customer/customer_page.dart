import 'package:flutter/material.dart';
import 'package:kc_app/models/customer.dart';
import 'package:kc_app/pages/customer/customer_form_page.dart';
import 'package:kc_app/repositories/customer_repository.dart';

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});

  @override
  State<CustomerPage> createState() => _CustomerStatePage();
}

class _CustomerStatePage extends State<CustomerPage> {
  final CustomerRepository _customerRepository = CustomerRepository();
  late Future<List<Customer>> customers;

  @override
  void initState() {
    super.initState();
    _loadCustomers();
  }

  void _loadCustomers() {
    customers = _customerRepository.getAll();
  }

  void _onDelete(int id) async {
    final bool = await _customerRepository.delete(id);
    if (bool) setState(_loadCustomers);
  }

  void _onAdd() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CustomerFormPage()),
    ).then((value) {
      if (value) setState(_loadCustomers);
    });
  }

  void _showDetails(Customer customer) async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final height = MediaQuery.of(context).size.height * 0.5;
        return SizedBox(
          height: height,
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(customer.firstName),
                Text(customer.middleName),
                Text(customer.lastName),
                Text(customer.contactNumber),
                Text(customer.address),
                Text(customer.createDate ?? ''),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Customer>>(
        future: customers,
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.none:
              return const Center(child: Text('No connection.'));
            case ConnectionState.active:
            case ConnectionState.waiting:
              return const Center(child: CircularProgressIndicator());
            case ConnectionState.done:
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final customers = snapshot.data ?? [];
              return ListView.builder(
                itemCount: customers.length,
                itemBuilder: (context, index) {
                  final customer = customers.elementAt(index);
                  return ListTile(
                    leading: Text('${customer.id ?? 0}'),
                    title: Text(
                      '${customer.firstName} ${customer.middleName} ${customer.lastName}',
                    ),
                    subtitle: Text(customer.contactNumber),
                    trailing: IconButton(
                      onPressed: () => _onDelete(customer.id!),
                      icon: Icon(Icons.delete),
                    ),
                    onTap: () => _showDetails(customer),
                  );
                },
              );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
