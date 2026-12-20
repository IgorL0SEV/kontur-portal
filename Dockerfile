# Образ учебного портала «Контур». Приложение — стандартная библиотека Python,
# внешние зависимости не нужны.
FROM python:3.12-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

COPY check_access.py server.py ./
COPY web ./web

EXPOSE 8775

# Внутри контейнера адрес привязки задаёт compose-команда (см. docker-compose.yml).
CMD ["python", "server.py"]
