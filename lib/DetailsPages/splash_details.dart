import 'package:final_project/DetailsPages/sales_page.dart';
import 'package:final_project/Models/product.dart';
import 'package:final_project/Providers/cartProviders.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailsPage extends StatelessWidget {
  final Product product;

  const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    double W = MediaQuery.of(context).size.width;
    final conSize = MediaQuery.of(context).size.width * 0.4;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Details Page'),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SalesPage()),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
              ),
            ),
          ],
        ),

        body: Column(
          children: [
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Center(
                  child: Container(
                    width: conSize,
                    height: conSize,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFB71C1C),
                        width: 5,
                      ),
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFD1DC),
                    ),
                    child: Image.network(product.images!.first),
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      constraints: BoxConstraints(maxWidth: W - 50),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.title),
                          const SizedBox(height: 5),
                          Text('Category : ${product.category}'),
                          const SizedBox(height: 5),
                          Text('Price : ${product.price}'),
                          const SizedBox(height: 5),
                          Text(product.description),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        bottomNavigationBar: SizedBox(
          height: 70,
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFB71C1C),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Price : \$${product.price}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    context.read<CartProvider>().addProduct(product);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SalesPage()),
                    );
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Add To Cart'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFFB71C1C),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
