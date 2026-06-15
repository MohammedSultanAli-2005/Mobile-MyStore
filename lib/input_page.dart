import 'package:final_project/Customs/custom_checkboks.dart';
import 'package:final_project/Customs/custom_date.dart';
import 'package:final_project/Customs/custom_email.dart';
import 'package:final_project/Customs/custom_gender.dart';
import 'package:final_project/Customs/custom_name.dart';
import 'package:final_project/Customs/custom_password.dart';
import 'package:final_project/Customs/custom_phone.dart';
import 'package:final_project/Main-screen/All_Product_Pages/prod.dart';
import 'package:final_project/Providers/sherd.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:validators/validators.dart' as validators;

class InputsPage extends StatefulWidget {
  const InputsPage({super.key});

  @override
  State<InputsPage> createState() => _InputsPageState();
}

class _InputsPageState extends State<InputsPage> {
  final nameInput = TextEditingController();
  final emailInput = TextEditingController();
  final passInput = TextEditingController();
  final phoneInput = TextEditingController();
  final dateInput = TextEditingController();
  final genderInput = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final passWordByRegex = RegExp(
    r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{6,}$',
  );
  bool agree = false;

  @override
  void dispose() {
    nameInput.dispose();
    emailInput.dispose();
    passInput.dispose();
    phoneInput.dispose();
    dateInput.dispose();
    genderInput.dispose();
    super.dispose();
  }

  void clearForm() {
    nameInput.clear();
    emailInput.clear();
    passInput.clear();
    phoneInput.clear();
    dateInput.clear();
    genderInput.clear();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Scaffold(
          appBar: AppBar(title: Text('Registration Form'), centerTitle: true),
          body: Align(
            alignment: AlignmentGeometry.topCenter,
            child: SizedBox(
              width: screenWidth * 0.9,
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,

                    children: [
                      Align(
                        alignment: AlignmentGeometry.center,
                        child: Text(
                          'Create a new Account ',
                          style: Theme.of(
                            context,
                          ).textTheme.displaySmall!.copyWith(color: Colors.red),
                        ),
                      ),
                      SizedBox(height: 5),
                      CustomName(
                        label: ' Full Name ',
                        controller: nameInput,
                        validator: (text) {
                          if (text == null || text.isEmpty) {
                            return 'Enter The name ?? ';
                          }
                          if (!validators.isAlpha(text)) {
                            return 'Enter the valid Name';
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 5),
                      CustomEmail(
                        keybourd: TextInputType.emailAddress,
                        label: ' Email',
                        controller: emailInput,
                        validator: (text) {
                          if (text == null || text.isEmpty) {
                            return 'Enter your Email ??';
                          }
                          if (!validators.isEmail(text)) {
                            return 'inter a valid Email !!!';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 5),
                      CustomPassword(
                        label: 'PassWord',
                        controller: passInput,
                        validator: (text) {
                          if (text == null || text.isEmpty) {
                            return 'Enter your password ??';
                          }
                          if (!passWordByRegex.hasMatch(text)) {
                            return 'Enter a Strong Password that contain uppercase and lowercase letters, numbers, symbols, and be at least 6 characters long.';
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 5),
                      CustomPhone(
                        keybourd: TextInputType.number,
                        label: 'Phone Number',
                        controller: phoneInput,
                        validator: (text) {
                          if (text == null || text.isEmpty) {
                            return 'Enter The phone Number  ?? ';
                          }
                          if (!validators.isNumeric(text)) {
                            return 'Enter A valid phone Number  !!!';
                          }
                          if (text.length != 10) {
                            return 'Phone number Should be 10 numbers';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 5),
                      CustomDate(
                        label: 'Choose Date',
                        controller: dateInput,
                        validator: (text) {
                          if (text == null || text.isEmpty) {
                            return 'Enter The Date ?? ';
                          }
                          if (!validators.isDate(text)) {
                            return 'Enter A valid Date !!!';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 5),
                      CustomGenderE(
                        label: 'gender ',
                        controller: genderInput,
                        validator: (text) {
                          if (text == null || text.isEmpty) {
                            return 'Enter The gender   ?? ';
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 5),
                      CustomCheckbox(
                        text: 'I agree to the term and condition',
                        onChanged: (val) {
                          setState(() {
                            agree = val;
                          });
                        },
                      ),
                      SizedBox(height: 5),
                      ElevatedButton(
                        onPressed: () async {
                          if (!agree) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'You Shoud Agree to the term and condition',
                                ),
                                duration: Duration(seconds: 5),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if (formKey.currentState!.validate()) {
                            await context.read<UserProvider>().saveUser(
                              name: nameInput.text.trim(),
                              email: emailInput.text.trim(),
                              password: passInput.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Welcome Your Account has been Successfully registered ',
                                ),
                                duration: Duration(seconds: 5),
                                backgroundColor: Colors.green,
                              ),
                            );
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (context) => Prod()),
                            );
                            clearForm();
                          }
                        },
                        child: Text(
                          'Account',
                          style: Theme.of(
                            context,
                          ).textTheme.displaySmall!.copyWith(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
