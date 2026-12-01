// screens/products_screen.dart
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class ProductsScreen extends StatefulWidget{
  const ProductsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen>{
  final ApiService apiService = ApiService();

  List<Product> products = [];

  bool isLoading = true;

  String? errormessage;

  @override
  void initState(){
    super.initState();

    loadProducts();
  }

  Future<void>  loadProducts()async {
    try {
      final List<Product> data = await apiService.getProducts();

      setState(() {
        products = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errormessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),

      body: isLoading? 
        const Center(
          child: CircularProgressIndicator(),
        ) 
      :errormessage != null
        ?Center(
          child: Text(errormessage!),
        )
      :products.isEmpty
        ? const Center(
          child: Text('No products found'),
        )
      : GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: 
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ), 
        itemCount: products.length,
        itemBuilder: (context,index){
          final Product product = products[index];

          return ProductCard(
            product: product,
            onTap: (){
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => ProductDetailsScreen(
                    product: product
                  ),
                ),
              );
            }
          );
        }
      ),
    );
  }
}