// widgets/product_card.dart
import 'package:flutter/material.dart';

  import '../models/product.dart';

  class ProductCard extends StatelessWidget{
    final Product product;
    final VoidCallback onTap;
    const ProductCard({
      super.key,
      required this.product,
      required this.onTap,
    });

    @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),

        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),

                  child: Image.network(
                    product.image,
                    width: double.infinity,
                    fit: BoxFit.cover,

                    errorBuilder: (context,error,stackTrace){
                      return const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          size: 50,
                        ),
                      );
                    },
                  ),
                )
              ),

              const SizedBox(height: 10),

              Text(
                product.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 5),

              Text(
                '${product.price} EGP',
                style: TextStyle(
                  fontSize: 16,
                ),
              )
            ],
          ),
        ),
      ),
    );   
  }
}