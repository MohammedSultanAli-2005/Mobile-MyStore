import 'package:final_project/AddProduct/add_Password_to_addProduct.dart';
import 'package:final_project/DeleteProduct/pass_Word_To_Delate.dart';
import 'package:final_project/Main-screen/All_Product_Pages/action.dart';
import 'package:final_project/Main-screen/All_Product_Pages/favorit_list.dart';
import 'package:final_project/Main-screen/All_Product_Pages/first_list.dart';
import 'package:final_project/Main-screen/All_Product_Pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

class Prod extends StatefulWidget {
  const Prod({super.key});

  @override
  State<Prod> createState() => _ProdState();
}

class _ProdState extends State<Prod> {
  int curentTap = 0;
  final currColor = Colors.red;
  final appBarTitls = ['Product', 'Favorite', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: SpeedDial(
          child: Icon(Icons.menu),
          children: [
            SpeedDialChild(
              child: Icon(Icons.add),
              label: 'Add Product',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PasswordToAddProduct(),
                  ),
                );
              },
            ),
            SpeedDialChild(
              child: Icon(Icons.minimize),
              label: 'Delete Product',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PasswordTodeleteProduct(),
                  ),
                );
              },
            ),
          ],
        ),
        appBar: AppBar(
          actions: [ActionResponsive()],
          title: Text(appBarTitls[curentTap]),
        ),
        body: IndexedStack(
          index: curentTap,
          children: [ListProduct(), FavoriteScreen(), Profile()],
        ),
        bottomNavigationBar: NavigationBar(
          indicatorColor: Color(0xFFB71C1C),
          backgroundColor: Color(0xFFFFD1DC),

          height: 50,
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          selectedIndex: curentTap,
          onDestinationSelected: (index) {
            setState(() {
              curentTap = index; // هنا فقط تحديث المتغير
            });
          },

          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
