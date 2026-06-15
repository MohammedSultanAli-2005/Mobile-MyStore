import 'package:final_project/Main-screen/All_Product_Pages/prod.dart';
import 'package:final_project/Providers/cartProviders.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text('Purchases'), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Quantity',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              SizedBox(height: 5),
              Text(
                cart.totalQuantity.toString(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              Text(
                'Total Price',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              SizedBox(height: 5),
              Text(
                '\$${cart.totalPrice.toString()}',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              Divider(),

              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items.values.toList()[index];

                    return ListTile(
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Color.fromARGB(255, 133, 11, 2),
                        ),
                        onPressed: () {
                          context.read<CartProvider>().removeProduct(
                            item.product.id,
                          );
                        },
                      ),
                      leading: item.product.images != null
                          ? Image.network(
                              item.product.images!.first,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            )
                          : null,
                      title: Text(
                        item.product.title,
                        style: Theme.of(context).textTheme.headlineSmall!
                            .copyWith(
                              color: Color(0xFFB71C1C),
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      subtitle: Text(
                        'Qty: ${item.quantity} | \$${item.totalPrice.toString()}',
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          hoverColor: Color(0xFFB71C1C),
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => Prod()));
          },
          child: Icon(Icons.add),
          tooltip: 'Sales a nother',
        ),
      ),
    );
  }
}
