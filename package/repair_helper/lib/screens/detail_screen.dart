import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/app_store.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    final saved = context.watch<AppStore>().contains(product.id);
    return Scaffold(
      appBar: AppBar(title: const Text('Устройство')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Hero(
            tag: 'product-${product.id}',
            child: SizedBox(
              height: 230,
              child: Image.network(
                product.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.phone_android, size: 100),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            product.title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(
            '\$${product.price.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text(product.description),
          const SizedBox(height: 30),
          FilledButton.icon(
            onPressed: () => context.read<AppStore>().toggle(product.id),
            icon: Icon(saved ? Icons.check : Icons.bookmark_add),
            label: Text(
              saved
                  ? 'Сохранено для консультации'
                  : 'Сохранить для консультации',
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Цены и описания предоставляет открытый каталог DummyJSON. Это учебный проект, запись на ремонт не оформляется.',
          ),
        ],
      ),
    );
  }
}
