// Задание №1. Информация о мобильном устройстве
void showDeviceInfo(String model, String os, int storageGb) {
  print('--- Задание №1: Информация об устройстве ---');
  print('Модель: $model');
  print('Операционная система: $os');
  print('Внутренняя память: $storageGb ГБ\n');
}

// Задание №2. Расчёт свободной памяти
int calculateFreeStorage(int totalStorageGb, int usedStorageGb) {
  if (totalStorageGb < 0 || usedStorageGb < 0) {
    throw ArgumentError('Объём памяти не может быть отрицательным.');
  }
  if (usedStorageGb > totalStorageGb) {
    throw ArgumentError(
      'Занятая память ($usedStorageGb ГБ) не может превышать общий объём ($totalStorageGb ГБ).',
    );
  }
  return totalStorageGb - usedStorageGb;
}

// Задание №3. Класс User
class User {
  String name;
  String email;
  int age;

  User({required this.name, required this.email, required this.age});

  void showUserInfo() {
    print('Пользователь: $name | Email: $email | Возраст: $age');
  }
}

// Задание №4. Класс Battery
class Battery {
  int capacity;
  int batteryLevel;

  Battery({required this.capacity, required this.batteryLevel});

  void showBatteryInfo() {
    print(
      'Ёмкость аккумулятора: $capacity мАч | Уровень заряда: $batteryLevel%',
    );
  }

  String getBatteryStatus() {
    if (batteryLevel < 0 || batteryLevel > 100) {
      return 'Некорректный уровень заряда';
    } else if (batteryLevel <= 15) {
      return 'Критически низкий заряд';
    } else if (batteryLevel <= 50) {
      return 'Средний уровень заряда';
    } else if (batteryLevel < 100) {
      return 'Хороший уровень заряда';
    } else {
      return 'Аккумулятор полностью заряжен';
    }
  }
}

// Задание №5. Система мониторинга смартфона
class Smartphone {
  String model;
  String os;
  int ramGb;
  int totalStorageGb;
  int usedStorageGb;
  int batteryLevel;

  Smartphone({
    required this.model,
    required this.os,
    required this.ramGb,
    required this.totalStorageGb,
    required this.usedStorageGb,
    required this.batteryLevel,
  });

  void showSpecs() {
    print('Модель: $model');
    print('ОС: $os');
    print('Оперативная память: $ramGb ГБ');
    print(
      'Внутреннее хранилище: $totalStorageGb ГБ (занято: $usedStorageGb ГБ)',
    );
    print('Уровень заряда: $batteryLevel%');
  }

  int getFreeStorage() {
    return calculateFreeStorage(totalStorageGb, usedStorageGb);
  }

  String getBatteryStatus() {
    if (batteryLevel <= 15) {
      return 'Низкий уровень заряда';
    } else if (batteryLevel <= 80) {
      return 'Нормальный уровень заряда';
    } else {
      return 'Высокий уровень заряда';
    }
  }

  void printReport() {
    print('=== Отчёт по смартфону: $model ===');
    showSpecs();
    try {
      int freeGb = getFreeStorage();
      print('Свободно памяти: $freeGb ГБ');
    } catch (e) {
      print('Ошибка расчёта памяти: $e');
    }
    print('Состояние батареи: ${getBatteryStatus()}');
    print('====================================\n');
  }
}

void main() {
  // 1. Вызов функции из задания №1
  showDeviceInfo('Pixel 8a', 'Android 15', 128);

  // 2. Проверка функции из задания №2
  print('--- Задание №2: Свободная память ---');
  try {
    int freeStorage = calculateFreeStorage(256, 94);
    print('Свободно памяти: $freeStorage ГБ\n');
  } catch (e) {
    print('Ошибка: $e\n');
  }

  // 3. Создание двух объектов User из задания №3
  print('--- Задание №3: Пользователи ---');
  var user1 = User(name: 'Алина', email: 'alina@example.com', age: 20);
  var user2 = User(name: 'Тимур', email: 'timur@example.com', age: 23);
  user1.showUserInfo();
  user2.showUserInfo();
  print('');

  // 4. Создание объекта Battery из задания №4
  print('--- Задание №4: Аккумулятор ---');
  var battery = Battery(capacity: 5000, batteryLevel: 14);
  battery.showBatteryInfo();
  print('Статус: ${battery.getBatteryStatus()}\n');

  // 5. Создание трёх объектов Smartphone и отчёты из задания №5
  var phone1 = Smartphone(
    model: 'Galaxy S24',
    os: 'Android 14',
    ramGb: 8,
    totalStorageGb: 256,
    usedStorageGb: 120,
    batteryLevel: 86,
  );

  var phone2 = Smartphone(
    model: 'iPhone 15',
    os: 'iOS 18',
    ramGb: 6,
    totalStorageGb: 128,
    usedStorageGb: 105,
    batteryLevel: 12,
  );

  var phone3 = Smartphone(
    model: 'Redmi Note 13',
    os: 'Android 14',
    ramGb: 12,
    totalStorageGb: 512,
    usedStorageGb: 210,
    batteryLevel: 54,
  );

  phone1.printReport();
  phone2.printReport();
  phone3.printReport();
}
