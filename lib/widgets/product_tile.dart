import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, required this.onTap});
  final Product product;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.all(12),
          leading: Hero(
            tag: 'product-${product.id}',
            child: SizedBox(
              width: 64,
              height: 64,
              child: Image.network(
                product.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.phone_android),
              ),
            ),
          ),
          title:
              Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}
