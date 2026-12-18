import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/app_store.dart';
import '../services/product_api.dart';
import '../widgets/product_tile.dart';
import 'detail_screen.dart';
import 'saved_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  late Future<List<Product>> products;
  Timer? _searchDelay;
  String query = '';

  @override
  void dispose() {
    _searchDelay?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    products = ProductApi().fetch();
  }

  void reload() => setState(() => products = ProductApi().fetch());

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppStore>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('FixPoint'),
        actions: [
          IconButton(
            tooltip: 'Сменить тему',
            onPressed: () => context.read<AppStore>().setTheme(!store.darkMode),
            icon: Icon(store.darkMode ? Icons.light_mode : Icons.dark_mode),
          ),
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SavedScreen(),
              ),
            ),
            icon: const Icon(Icons.bookmark),
            label: Text('${store.selected.length}'),
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done)
            return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 48),
                  const SizedBox(height: 12),
                  const Text('Не удалось загрузить каталог'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: reload,
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          final list = snapshot.data!
              .where((product) => product.title.toLowerCase().contains(query))
              .toList();
          return RefreshIndicator(
            onRefresh: () async {
              reload();
              try {
                await products;
              } catch (_) {/* Error state offers retry. */}
            },
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Поможем выбрать технику',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Сравните устройства и сохраните варианты для консультации.',
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Поиск устройства',
                        border: OutlineInputBorder()),
                    onChanged: (value) {
                      _searchDelay?.cancel();
                      _searchDelay =
                          Timer(const Duration(milliseconds: 350), () {
                        if (mounted)
                          setState(() => query = value.trim().toLowerCase());
                      });
                    },
                  ),
                ),
                if (list.isEmpty)
                  const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: Text('Ничего не найдено'))),
                for (final product in list)
                  ProductTile(
                    product: product,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(product: product),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
