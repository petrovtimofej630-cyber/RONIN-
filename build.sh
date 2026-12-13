#!/usr/bin/env bash
set -euo pipefail

echo "==> Подготовка папки www"
mkdir -p www

cp index.html www/
cp models.js www/
cp world.js www/

echo "==> Проверка игры"
test -f www/index.html

echo "==> Установка зависимостей"
npm install

echo "==> Создание Android-проекта"
if [ ! -d android ]; then
  npx cap add android
fi

echo "==> Копирование Java"
mkdir -p android/app/src/main/java/com/panelkagames/ronin
cp MainActivity.java android/app/src/main/java/com/panelkagames/ronin/MainActivity.java

echo "==> Синхронизация Capacitor"
npx cap sync android

echo "==> Сборка APK"
cd android
chmod +x gradlew
./gradlew assembleDebug

echo "APK ГОТОВ"
