import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/repair_service.dart';
import '../providers/app_store.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ids = context.watch<AppStore>().selected;
    final services =
        repairServices.where((service) => ids.contains(service.id));
    final devices = ids.where((id) => id > 0).length;
    return Scaffold(
      appBar: AppBar(title: Text('Моё обращение (${ids.length})')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (ids.isEmpty)
          const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('Выберите услугу на главном экране'))),
        for (final service in services)
          Card(
              child: ListTile(
            leading: const Icon(Icons.build_outlined),
            title: Text(service.title),
            subtitle: Text(service.description),
            trailing: IconButton(
                tooltip: 'Удалить',
                icon: const Icon(Icons.close),
                onPressed: () => context.read<AppStore>().toggle(service.id)),
          )),
        if (devices > 0)
          Card(
              child: ListTile(
                  leading: const Icon(Icons.phone_android),
                  title: Text('Сохранено устройств: $devices'),
                  subtitle: const Text('Выбраны в каталоге устройств'))),
        if (ids.isNotEmpty)
          const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                  'Это предварительный список для консультации. Запись не отправляется; итоговая цена определяется после диагностики.')),
      ]),
    );
  }
}
