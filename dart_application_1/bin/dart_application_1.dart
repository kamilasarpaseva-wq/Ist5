void main(List<String> arguments) {
  String name = "kamila";
  int age = 19;
  String speciality = 'информационные системы и технологии';
  int course = 2;
  print('имя: $name');
  print('возраст: $age');
  print('специальность: $speciality');
  print('курс: $course');

  print('\n МОЁ МОБИЛЬНОЕ УСТРОЙСТВО');
  String brand = "Apple";
  String model = "iPhone 13";
  String os = "iOS";
  int ram = 4;
  int storage = 128;
  double screenSize = 6.1;

  print('Производитель: $brand');
  print('Модель: $model');
  print('ОС: $os');
  print('RAM: $ram ГБ');
  print('Хранилище: $storage ГБ');
  print('Экран: $screenSize дюйма');

  print('\n Расчёт свободного пространства');
  int totalStorage = 256;
  int usedStorage = 173;
  int freeStorage = totalStorage - usedStorage;

  print('Всего памяти: $totalStorage ГБ');
  print('Занято памяти: $usedStorage ГБ');
  print('Свободное пространство: $freeStorage ГБ');
}
