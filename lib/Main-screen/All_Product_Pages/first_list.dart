import 'package:final_project/DetailsPages/splash_details.dart';
import 'package:final_project/Models/product.dart';
import 'package:final_project/Providers/cartProviders.dart';
import 'package:final_project/Providers/favorit.dart';
import 'package:final_project/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListProduct extends StatefulWidget {
  const ListProduct({super.key});

  @override
  State<ListProduct> createState() => _ListProductState();
}

class _ListProductState extends State<ListProduct> {
  final APIServise api = APIServise.api;
  late Future<List<Product>> products; 

  @override
  void initState() {
    super.initState();
    products = api.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final providerFav = FavoriteProvider.of(context);
    final double width = MediaQuery.of(context).size.width;

    int crossAxisCount = (width / 250).floor();
    crossAxisCount = crossAxisCount.clamp(2, 6);

    return FutureBuilder<List<Product>>(
      future: products,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        final items = snapshot.data!;

        return GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final product = items[index];

            return InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => DetailsPage(product: product),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color(0xFFFFD1DC),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: InkWell(
                            onTap: () => providerFav.toggleFavorite(product.id),
                            child: Icon(
                              providerFav.isFavorite(product.id)
                                  ? Icons.favorite
                                  : Icons.favorite_border_outlined,
                              color: Colors.red,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: InkWell(
                            onTap: () {
                              final cart = context.read<CartProvider>();

                              if (cart.items.containsKey(product.id)) {
                                cart.removeProduct(product.id);
                              } else {
                                cart.addProduct(product);
                              }
                            },
                            child: Icon(
                              context.watch<CartProvider>().items.containsKey(
                                    product.id,
                                  )
                                  ? Icons.shopping_cart
                                  : Icons.add_shopping_cart,
                              color:
                                  context
                                      .watch<CartProvider>()
                                      .items
                                      .containsKey(product.id)
                                  ? Colors.green
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: Image.network(
                                product.images!.first,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              product.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: Text(
                                '\$${product.price}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
