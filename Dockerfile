# 1. Базовый образ: Берем официальный Python
FROM python:3.11-slim

# 2. Переменная окружения: Чтобы логи Gunicorn не буферизировались
ENV PYTHONUNBUFFERED 1

# 3. Рабочая директория внутри контейнера
WORKDIR /usr/src/app

# 4. Копируем файл зависимостей и устанавливаем их
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# 5. Копируем сам код приложения
COPY . .

# 6. Открываем порт, на котором слушает Gunicorn
EXPOSE 8000

# 7. Команда, которая запустится при старте контейнера
# (Заменяет systemd/gunicorn команду из Уровня 1)
CMD ["gunicorn", "--workers", "3", "--bind", "0.0.0.0:8000", "app:app"]
