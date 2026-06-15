import 'package:final_project/Models/product.dart';
import 'package:final_project/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:validators/validators.dart' as validator;

class DeleteProduct extends StatefulWidget {
  const DeleteProduct({super.key});

  @override
  State<DeleteProduct> createState() => _DeleteProductState();
}

class _DeleteProductState extends State<DeleteProduct> {
  TextEditingController prodId = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final api = APIServise.api;
  Future<List<Product>> product = APIServise.api.getProducts();

  int countOfList = 0;

  Future<int> getCount() async {
    List<Product> countListP = await product;
    int count = countListP.length;
    return count;
  }

  @override
  void initState() {
    super.initState();
    _loadCount();
  }

  Future<void> _loadCount() async {
    countOfList = await getCount();
    setState(() {});
  }

  @override
  void dispose() {
    prodId.dispose();
    super.dispose();
  }

  void clear() {
    prodId.clear();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text('Deleate Product '), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Center(
            child: SizedBox(
              width: screenWidth * 0.9,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Inter The ID of the Number That your want to delete ',
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: prodId,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please Inter The Product ID ';
                        }
                        if (!validator.isInt(value) || int.parse(value) <= 0) {
                          return 'Enter a valid price > 0';
                        }
                        if (int.parse(value) > countOfList) {
                          return 'Enter Avalid Number ';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          try {
                            await api.deleteProduct(int.parse(prodId.text));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Product deleted: ${prodId.text}',
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                            clear();
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('failed deleted: ${prodId.text}'),
                                backgroundColor: Color.fromARGB(255, 252, 2, 2),
                              ),
                            );
                          }
                        }
                      },
                      child: Text('Delete'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
