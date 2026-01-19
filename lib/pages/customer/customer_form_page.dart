import 'package:flutter/material.dart';
import 'package:kc_app/components/form_components.dart';
import 'package:kc_app/models/customer.dart';
import 'package:kc_app/repositories/customer_repository.dart';

class CustomerFormPage extends StatefulWidget {
  final Customer? customer;
  const CustomerFormPage({super.key, this.customer});
  @override
  State<CustomerFormPage> createState() => _CreateEditCustomerState();
}

class _CreateEditCustomerState extends State<CustomerFormPage> {
  final _formKey = GlobalKey<FormState>();
  final CustomerRepository _customerRepository = CustomerRepository();

  late Customer _formData;

  @override
  void initState() {
    super.initState();
    _formData =
        widget.customer ??
        Customer(
          firstName: '',
          middleName: '',
          lastName: '',
          contactNumber: '',
          address: '',
        );
  }

  void _saveCustomer() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    bool success = false;
    if (widget.customer == null) {
      final result = await _customerRepository.insert(_formData);
      success = result;
    } else {
      success = await _customerRepository.update(_formData);
      debugPrint('Update success: $success');
    }

    if (!mounted) return;

    if (success) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to save customer')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.customer != null;

    return Scaffold(
      appBar: AppBar(title: Text((isEditing) ? 'Create' : 'Edit')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                label: 'First Name',
                initialValue: _formData.firstName,
                onSaved: (val) =>
                    _formData = _formData.copyWith(firstName: val),
                validator: (val) => val!.isEmpty ? 'Enter first name' : null,
              ),

              CustomTextFormField(
                label: 'Middle Name',
                initialValue: _formData.middleName,
                onSaved: (val) =>
                    _formData = _formData.copyWith(middleName: val),
                validator: (val) => val!.isEmpty ? 'Enter middle name' : null,
              ),

              CustomTextFormField(
                label: 'Last Name',
                initialValue: _formData.lastName,
                onSaved: (val) => _formData = _formData.copyWith(lastName: val),
                validator: (val) => val!.isEmpty ? 'Enter last name' : null,
              ),

              CustomTextFormField(
                label: 'Contact number',
                initialValue: _formData.contactNumber,
                onSaved: (val) =>
                    _formData = _formData.copyWith(contactNumber: val),
                validator: (val) =>
                    val!.isEmpty ? 'Enter contact number' : null,
              ),

              CustomTextFormField(
                label: 'Address',
                initialValue: _formData.address,
                onSaved: (val) => _formData = _formData.copyWith(address: val),
                validator: (val) => val!.isEmpty ? 'Enter address' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _saveCustomer, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
