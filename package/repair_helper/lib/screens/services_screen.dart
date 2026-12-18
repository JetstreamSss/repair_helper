import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/repair_service.dart';
import '../providers/app_store.dart';
import 'catalog_screen.dart';
import 'saved_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppStore>();
    return Scaffold(
      appBar: AppBar(title: const Text('FixPoint'), actions: [
        IconButton(
            tooltip: 'Тема',
            onPressed: () => context.read<AppStore>().setTheme(!store.darkMode),
            icon: Icon(store.darkMode ? Icons.light_mode : Icons.dark_mode)),
        TextButton.icon(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SavedScreen())),
            icon: const Icon(Icons.assignment_outlined),
            label: Text('${store.selected.length}')),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Ремонт техники',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        const Text(
            'Выберите услуги для предварительного обращения. Стоимость уточняется после диагностики.'),
        const SizedBox(height: 18),
        for (final service in repairServices)
          Card(
              child: ListTile(
            leading: const Icon(Icons.build_circle_outlined),
            title: Text(service.title),
            subtitle: Text(service.description),
            trailing: Icon(store.contains(service.id)
                ? Icons.check_circle
                : Icons.add_circle_outline),
            onTap: () => context.read<AppStore>().toggle(service.id),
          )),
        const SizedBox(height: 20),
        FilledButton.icon(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const CatalogScreen())),
            icon: const Icon(Icons.phone_android),
            label: const Text('Посмотреть каталог устройств')),
      ]),
    );
  }
}
