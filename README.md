# Тестовый стенд X-Forwarded-For для N nginx

## Состав

- docker-compose.yml - описание стенда;
- nginx/nginx1.conf - конфигурация первого nginx;
- nginx/nginx2.conf - конфигурация второго nginx;
- nginx/nginx3.conf - конфигурация третьего nginx;
- app/app.py - простое HTTP-приложение, которое выводит полученные заголовки;
- commands.sh - команды запуска и проверки через curl.

## Запуск

```bash
docker compose up --build -d
```

## Проверка

```bash
bash commands.sh
```

## Суть решения

Пользовательский X-Forwarded-For не используется как источник доверенной информации.
Между nginx используется служебный заголовок X-Internal-XFF.
Если запрос пришел не от доверенного nginx, все входящие заголовки X-Forwarded-For и X-Internal-XFF игнорируются.
Каждый nginx добавляет в цепочку свой IP.
В приложение передается только очищенный X-Forwarded-For.
