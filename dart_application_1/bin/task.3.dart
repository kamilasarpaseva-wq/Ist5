import 'dart:async';

void main() {
  print(' 1 баллы за семестр:');
  int score = 84;
  if (score >= 90 && score <= 100) {
    print('отлично');
  } else if (score >= 75 && score <= 89) {
    print('хорошо');
  } else if (score >= 60 && score <= 74) {
    print('удволетворительно');
  } else if (score >= 0 && score <= 59) {
    print('неудволитворительно');
  } else {
    print('ошибка');
  }

  print(' 2 состояние батареи:');
  int battery = 65;
  if (battery >= 80 && battery <= 100) {
    print('высокий');
  } else if (battery >= 40 && battery <= 79) {
    print('нормальный');
  } else if (battery >= 20 && battery <= 39) {
    print('низкий');
  } else if (battery >= 0 && battery <= 19) {
    print('критичекий');
  }

  print('3 интернет:');
  bool isWiFiConnected = false;
  bool isMobileConnected = true;
  bool hasInternet = isWiFiConnected || isMobileConnected;

  if (hasInternet) {
    print('подключен к интернету');
  } else {
    print('отсутвует подключение');
  }

  print('4 доступ к функциям:');
  bool isLoggedIn = false;
  bool Internet = true;
  bool isActiveAccount = false;
  bool canAccess = isLoggedIn && Internet && isActiveAccount;
  if (canAccess) {
    print('доступ разрешен');
  } else {
    print('доступ запрещен');
  }

  print('5 проверка доступа камеры');
  bool hasCamera = true;
  if (hasCamera) {
    print('разрешение получено');
  } else {
    print('нет разрешения');
  }

  print('6 проверка свободного места');
  double requiredSpaceGB = 2.0;
  double freeSpaceGB = 3.5;
  if (freeSpaceGB >= requiredSpaceGB) {
    print('установка приложения');
  } else {
    print('нет свободного места');
  }

  print('7 Анализ состояния устройства');
  int deviceBattery = 65;
  bool internetAccess = true;
  double freeStorage = 3.5;
  bool cameraPermission = true;
  bool userAuthorized = false;
  if (deviceBattery > 15 &&
      internetAccess &&
      freeStorage >= 2.0 &&
      cameraPermission &&
      userAuthorized) {
    print('все системы активны');
  } else {
    print('Внимание! Обнаружены ограничения:');
    if (deviceBattery <= 15) {
      print('- Критический уровень заряда батареи.');
    }
    if (!internetAccess) {
      print('- Отсутствует подключение к интернету.');
    }
    if (freeStorage < 2.0) {
      print('- Недостаточно свободного места для установки приложений.');
    }
    if (!cameraPermission) {
      print('- Нет доступа к камере.');
    }
    if (!userAuthorized) {
      print('- Пользователь не авторизован.');
    }
  }
}
