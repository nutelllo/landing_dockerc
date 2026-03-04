# 🦸 DevOps Hero Landing — Docker

## Структура файлов

```
.
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
└── devops-comic-landing.html
```

## 🚀 Быстрый старт

### Через Docker Compose (рекомендуется)
```bash
docker compose up -d
```
Открывай: http://localhost:8080

### Через Docker напрямую
```bash
# Сборка образа
docker build -t devops-hero-landing .

# Запуск контейнера
docker run -d -p 8080:80 --name devops-landing devops-hero-landing
```

## 🛠️ Полезные команды

```bash
# Посмотреть логи
docker logs devops-landing

# Остановить
docker compose down

# Пересобрать после изменений
docker compose up -d --build

# Проверить healthcheck
docker inspect --format='{{.State.Health.Status}}' devops-landing
```

## ☁️ Деплой в продакшн

### Docker Hub
```bash
docker build -t ваш_username/devops-landing:latest .
docker push ваш_username/devops-landing:latest
```

### На сервере
```bash
docker pull ваш_username/devops-landing:latest
docker run -d -p 80:80 --restart always ваш_username/devops-landing:latest
```
