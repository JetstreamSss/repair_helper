class RepairService {
  const RepairService(this.id, this.title, this.description);
  final int id;
  final String title;
  final String description;
}

const repairServices = [
  RepairService(-1, 'Диагностика',
      'Проверка устройства и определение причины неисправности'),
  RepairService(
      -2, 'Замена дисплея', 'Осмотр экрана и подбор совместимой детали'),
  RepairService(-3, 'Замена аккумулятора',
      'Проверка состояния батареи и замена при необходимости'),
  RepairService(
      -4, 'Чистка ноутбука', 'Удаление пыли и проверка системы охлаждения'),
];
