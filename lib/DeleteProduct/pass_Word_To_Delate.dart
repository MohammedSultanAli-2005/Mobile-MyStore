import 'package:final_project/Customs/custom_password.dart';
import 'package:final_project/DeleteProduct/deletePagePro.dart';
import 'package:flutter/material.dart';

class PasswordTodeleteProduct extends StatefulWidget {
  const PasswordTodeleteProduct({super.key});

  @override
  State<PasswordTodeleteProduct> createState() => _PasswordTodeleteProduct();
}

class _PasswordTodeleteProduct extends State<PasswordTodeleteProduct> {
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
                    Text(
                      style: TextStyle(fontWeight: FontWeight.bold),
                      'The Prosses on The Products is Sensitive , therefore we need to confirm the password ',
                    ),
                    SizedBox(height: 10),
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
                              builder: (context) => DeleteProduct(),
                            ),
                          );
                        }
                      },
                      child: Text("Enter"),
                    ),
                    SizedBox(height: 20),
                    Text(
                      style: TextStyle(fontWeight: FontWeight.bold),

                      '"You will not be able to Delete  any product unless you are one of the store admins. Please enter the password provided to you."',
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
