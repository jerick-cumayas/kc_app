import 'package:kc_app/models/customer.dart';
import 'package:kc_app/repositories/base_repository.dart';

class CustomerRepository extends BaseRepository<Customer> {
  @override
  String get tableName => 'customers';

  @override
  fromMap(Map<String, dynamic> map) {
    return Customer.fromMap(map);
  }
}
