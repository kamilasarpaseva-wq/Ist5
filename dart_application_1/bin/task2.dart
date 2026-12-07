void main() {
  print('интернет магазин');
  String productName = 'молоко';
  double priceProduck = 97.5;
  int count = 3;
  double total = priceProduck * count;
  print('название товара: $productName');
  print('цена товара:$priceProduck');
  print('количество: $count');
  print('итоговая цена: $total');

  print('\n учебная статистика');
  int totalDisciplines = 10;
  int completedDisciplines = 6;
  double gpa = 4.75;
  int remainingDisciplines = totalDisciplines - completedDisciplines;

  print('Количество дисциплин: $totalDisciplines');
  print('Завершено дисциплин: $completedDisciplines');
  print('Осталось дисциплин: $remainingDisciplines');
  print('Средний балл: $gpa');

  print('\n Состояние устройства');
  int batteryLevel = 85;
  bool isWifiConnected = true;
  bool isBluetoothEnabled = false;
  bool hasFreeStorage = true;

  print('Уровень заряда: $batteryLevel%');
  print('Подключение к Wi-Fi: ${isWifiConnected ? "Да" : "Нет"}');
  print('Подключение к Bluetooth: ${isBluetoothEnabled ? "Да" : "Нет"}');
  print('Наличие свободного места: ${hasFreeStorage ? "Да" : "Нет"}');

  print('\n Карточка мобильного приложения');
  String appName = 'TaskMaster Pro';
  String version = '2.4.1';
  int usersCount = 1500000;
  double appSizeMb = 48.5;
  bool isAvailable = true;

  print('Карточка приложения');
  print('Название: $appName');
  print('Версия: $version');
  print('Количество пользователей: $usersCount');
  print('Размер приложения: $appSizeMb МБ');
  print('Доступность: ${isAvailable ? "Доступно" : "Недоступно"}');
}
