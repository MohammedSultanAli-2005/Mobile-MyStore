import 'dart:convert';
import 'package:final_project/Models/product.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class APIServise {
  APIServise._();
  static final APIServise api = APIServise._();
  String authority = 'dummyjson.com';
  String path = '/products';

  Future<List<Product>> getProducts() async {
    Uri url = Uri.https(authority, path);
    Response response = await get(url);

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = json.decode(response.body);

      List productsJson = jsonData['products'];

      List<Product> products = productsJson
          .map((item) => Product.fromJson(item))
          .toList();

      return products;
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<Product> addProductSimple(String title, double price) async {
    Uri url = Uri.https(authority, '$path/add');
    var response = await http.post(
      url,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(<String, dynamic>{"title": title, "price": price}),
    );
    if (response.statusCode == 201) {
      return Product.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception(response.statusCode);
    }
  }

  Future<Response> deleteProduct(int id) async {
    Uri url = Uri.https(authority, '$path/$id');
    var response = await http.delete(
      url,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      return throw Exception(response.statusCode);
    }
  }
}
