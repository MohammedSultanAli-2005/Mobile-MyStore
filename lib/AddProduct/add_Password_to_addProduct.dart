import 'package:final_project/AddProduct/addP.dart';
import 'package:final_project/Customs/custom_password.dart';
import 'package:flutter/material.dart';

class PasswordToAddProduct extends StatefulWidget {
  const PasswordToAddProduct({super.key});

  @override
  State<PasswordToAddProduct> createState() => _PasswordToAddProductState();
}

class _PasswordToAddProductState extends State<PasswordToAddProduct> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();

  final String correctPassword = "MohammedAli@2005";

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Add Product'), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Center(
            child: SizedBox(
              width: screenWidth * 0.9,
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomPassword(
                      label: " PassWord",
                      controller: _passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please Enter the pass word ";
                        }
                        if (value != correctPassword) {
                          return "  The pass word is fail ";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddProductPage(),
                            ),
                          );
                        }
                      },
                      child: Text("Enter"),
                    ),
                    SizedBox(height: 20),
                    Text(
                      style: TextStyle(fontWeight: FontWeight.bold),

                      '"You will not be able to add any product unless you are one of the store admins. Please enter the password provided to you."',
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
