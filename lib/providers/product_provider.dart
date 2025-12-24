import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/product_model.dart';
import '../service/api_service.dart';

final apiProvider = Provider((ref) => ApiService());

final productProvider = FutureProvider<List<Product>>((ref) async {
  return ref.read(apiProvider).fetchProducts();
});
