@echo off 
chcp 65001 > nul
color 0A
title Price Parcer - инициализация проекта

echo.
echo -----------------------------------------
echo -----------------------------------------
echo.
echo                PRICE PARCER
echo.
echo -----------------------------------------
echo -----------------------------------------
echo.

:: 1. Проверка окружения....

echo [1/5] ПРоверка окружения...
echo.

if errorlevel 1 (
    echo Ошибка: Node.js не найден!
    echo Установите с https://nodejs.org/
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('node --version') do set NODE_VER=%%i
for /f "tokens=*" %%i in ('npm --version') do set NPM_VER=%%i
echo OK Node.js: %NODE_VER%
echo OK npm: %NPM_VER%
echo.
:: --------------------------------
:: 2. Установка зависимостей...
:: --------------------------------

echo [2/5] Установка зависимостей...
echo.

echo Устанавливаю пакеты из package.json...
call npm install --no-audit --progress=false
if errorlevel 1 (
    echo Ошибка установки зависимостей
    echo Попробуйте: npm cache clean --force
    pause
    exit /b 1
)
echo OK зависимости установлены успешно!
echo.

:: -----------------------------------
:: 3. Настройка конфигураций 
:: -----------------------------------

echo [3/5] настройка конфигураций...
echo.

:: Упрощённое создание .env.example
if not exist .env.example (
    echo Создаю .env.example...
    
    echo # Настройки Price Parser > .env.example
    echo. >> .env.example
    echo # ТАЙМИНГ >> .env.example
    echo REQUEST_DELAY=2000 >> .env.example
    echo MAX_PAGES=3 >> .env.example
    echo MAX_RETRIES=3 >> .env.example
    echo. >> .env.example
    echo # ВЫВОД >> .env.example
    echo OUTPUT_DIR=./data >> .env.example
    echo OUTPUT_FORMAT=excel >> .env.example
    echo FILE_PREFIX=products_ >> .env.example
    echo. >> .env.example
    echo # СЕТЬ >> .env.example
    echo USER_AGENT=Mozilla/5.0 >> .env.example
    echo. >> .env.example
    echo # ОТЛАДКА >> .env.example
    echo DEBUG=false >> .env.example
    echo LOG_LEVEL=info >> .env.example
    
    echo OK .env.example создан
) else (
    echo .env.example уже существует
)

:: Копирование
if not exist .env (
    copy .env.example .env /Y >nul
    echo OK .env создан из шаблона
) else (
    echo .env уже существует
)
echo.

:: ----------------------------------------
:: 4. СОЗДАНИЕ СТРУКТУРЫ ПРОЕКТА
:: ----------------------------------------

echo [4/5] Создание структуры проекта...
echo.

set "FOLDERS=src data utils logs tests"

for %%f in (%FOLDERS%) do (
    if not exist %%f (
        mkdir %%f 
        echo Создана папка: %%f
    ) else (
        echo Папка уже существует: %%f
    )
)
echo.


:: ----------------------------------------------------
:: ЗАВЕРШЕНИЕ
:: ----------------------------------------------------
echo ====================================================
echo.
echo  НАСТРОЙКА ПРОЕКТА УСПЕШНО ЗАВЕРШЕНА!
echo.
echo  ЧТО БЫЛО СДЕЛАНО:
echo.
echo   1. OK Проверка Node.js и npm
echo   2. OK Установка зависимостей
echo   3. OK Настройка .env файлов
echo   4. OK Создание структуры папок
echo.
echo  КОМАНДЫ ДЛЯ ЗАПУСКА:
echo.
echo   • Запуск парсера:    node src\scraper.js
echo   • Или через npm:     npm start
echo   • Перезапуск инита:  init.bat
echo.
echo   ФАЙЛЫ ДЛЯ РЕДАКТИРОВАНИЯ:
echo.
echo   • .env - ваши настройки (НЕ коммитить!)
echo   • src\scraper.js - основной код
echo   • .env.example - шаблон настроек
echo.
echo ====================================================
echo.
pause
    