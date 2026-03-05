# Базовый образ с Python
FROM python:3.11-slim

# Папка внутри контейнера
WORKDIR /app

# Список библиотек
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Код
COPY VTD_WEB_LAB_1.py .

# Открываем порт 4200
EXPOSE 4200

# Команда запуска 
CMD ["uvicorn", "VTD_WEB_LAB_1:app", "--host", "0.0.0.0", "--port", "4200"]