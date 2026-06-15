import 'package:final_project/DetailsPages/splash_details.dart';
import 'package:final_project/Models/product.dart';
import 'package:final_project/Providers/favorit.dart';
import 'package:final_project/service/api_service.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final APIServise api = APIServise.api;
  late Future<List<Product>> products;

  @override
  void initState() {
    super.initState();
    products = api.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final favoritProv = FavoriteProvider.of(context);

    return FutureBuilder<List<Product>>(
      future: products,
      builder: (context, shot) {
        if (shot.connectionState == ConnectionState.done) {
          final allProduct = shot.data!;
          final favoritProductElement = allProduct
              .where((products) => favoritProv.isFavorite(products.id))
              .toList();
          if (favoritProductElement.isEmpty) {
            return Center(
              child: Text(
                style: TextStyle(fontWeight: FontWeight.bold),
                'Your Dont Choose Any Favorit Products',
              ),
            );
          }
          if (shot.hasData) {
            return ListView.builder(
              itemCount: favoritProductElement.length,
              itemBuilder: (context, index) {
                final currentFavoritProduct = favoritProductElement[index];
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            DetailsPage(product: currentFavoritProduct),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Container(
                      height: 100,
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.red.shade200,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade500.withOpacity(0.3),
                            spreadRadius: 1,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: Image.network(
                              currentFavoritProduct.images!.first,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 20),
                          Text(
                            'Prise : ' +
                                '  ' +
                                currentFavoritProduct.price.toString() +
                                ' ' +
                                '\$',
                          ),
                          Spacer(),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              showDialog(
                                barrierDismissible: false,

                                // barrierColor: Colors.redAccent,
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Delete Confirmation'),
                                  content: const Text(
                                    'Are you sure you want to remove this product from favorites?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text('No'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        favoritProv.toggleFavorite(
                                          currentFavoritProduct.id,
                                        );
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text('Yes'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          if (shot.hasData) {
            return Text(shot.error.toString());
          }
        }
        return Center(child: CircularProgressIndicator());
      },
    );
  }
}
