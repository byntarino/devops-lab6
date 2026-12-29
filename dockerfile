# Базовый образ Python
FROM python:3.10-slim

# Рабочая директория
WORKDIR /app

# Установка зависимостей
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копирование приложения
COPY . .

# Открытие порта
EXPOSE 5000

# Запуск приложения
CMD ["python", "app.py"]