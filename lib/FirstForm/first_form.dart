import 'package:final_project/Customs/custom_email.dart';
import 'package:final_project/Main-screen/All_Product_Pages/prod.dart';
import 'package:final_project/Providers/sherd.dart';
import 'package:final_project/input_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:validators/validators.dart' as validators;

class FirstForm extends StatefulWidget {
  const FirstForm({super.key});

  @override
  State<FirstForm> createState() => _FirstFormState();
}

class _FirstFormState extends State<FirstForm> {
  final emailInput = TextEditingController();
  final passInput = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final userProv = context.read<UserProvider>();
    if (userProv.email != null) emailInput.text = userProv.email!;
    if (userProv.password != null)
      passInput.text = userProv.password.toString();
  }

  void dispose() {
    emailInput.dispose();
    passInput.dispose();

    super.dispose();
  }

  void clearForm() {
    emailInput.clear();
    passInput.clear();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: SafeArea(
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
                          'Do You Have an Account ',
                          style: Theme.of(
                            context,
                          ).textTheme.displaySmall!.copyWith(color: Colors.red),
                        ),
                      ),
                      SizedBox(height: 20),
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
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }
                          final userProv = context.read<UserProvider>();
                          final savedEmail = userProv.email;
                          if (savedEmail == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'No Account ,please create one Account',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          if (emailInput.text.trim() == savedEmail) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => Prod()),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Email Does Not Found , please Check your Email',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        child: Text(
                          'Enter',
                          style: Theme.of(context).textTheme.displaySmall!
                              .copyWith(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => InputsPage(),
                            ),
                          );
                        },
                        child: Text('Create Account'),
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
