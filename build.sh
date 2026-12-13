#!/usr/bin/env bash
set -euo pipefail

echo "==> Проверка файлов игры"
if [ ! -f www/index.html ]; then
  echo "ОШИБКА: нет www/index.html"
  exit 1
fi

echo "==> Установка зависимостей"
npm install

echo "==> Проверка Android-проекта"
if [ ! -d android ]; then
  npx cap add android
fi

echo "==> Настройка Java"
mkdir -p android/app/src/main/java/com/panelkagames/ronin
cp MainActivity.java android/app/src/main/java/com/panelkagames/ronin/MainActivity.java

echo "==> Копирование игры"
npx cap sync android

echo "==> Сборка APK"
cd android
chmod +x gradlew
./gradlew assembleDebug

echo "==> APK ГОТОВ"
