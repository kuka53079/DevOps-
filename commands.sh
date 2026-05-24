#!/usr/bin/env bash
set -e

# Запуск стенда
docker compose up --build -d

# Проверка, что контейнеры поднялись
docker compose ps

# 1. Прямые запросы через каждый nginx
echo "--- user -> nginx1 -> app ---"
curl -s http://localhost:8081/app

echo "--- user -> nginx2 -> app ---"
curl -s http://localhost:8082/app

echo "--- user -> nginx3 -> app ---"
curl -s http://localhost:8083/app

# 2. Цепочки nginx
echo "--- user -> nginx1 -> nginx2 -> app ---"
curl -s http://localhost:8081/n2/app

echo "--- user -> nginx2 -> nginx3 -> app ---"
curl -s http://localhost:8082/n3/app

echo "--- user -> nginx1 -> nginx2 -> nginx3 -> app ---"
curl -s http://localhost:8081/n2/n3/app

# 3. Проверка, что пользовательский поддельный X-Forwarded-For отбрасывается
echo "--- fake X-Forwarded-For must be ignored ---"
curl -s -H 'X-Forwarded-For: 1.1.1.1, 2.2.2.2' http://localhost:8081/app

# 4. Проверка подделки на длинной цепочке
echo "--- fake X-Forwarded-For must be ignored in chain ---"
curl -s -H 'X-Forwarded-For: 1.1.1.1, 2.2.2.2' http://localhost:8081/n2/n3/app

# 5. Проверка, что пользователь не может подделать служебный заголовок
echo "--- fake X-Internal-XFF must be ignored from external client ---"
curl -s -H 'X-Internal-XFF: 9.9.9.9' http://localhost:8081/n2/n3/app

# Остановка стенда
# docker compose down
