#!/bin/bash
# start_lab.sh — Dựng lại lab Damn Vulnerable RESTaurant API bằng ĐÚNG 1 lệnh.
# Chạy trong thư mục gốc của repo trên GitHub Codespace:  ./start_lab.sh
# Script tự: dọn container cũ/hỏng -> build image (nếu thiếu) -> chạy DB ->
#           chờ DB sẵn sàng -> chạy web API -> chờ API trả 200 -> public port 8091.

set -u
: "${POSTGRES_PASSWORD:?Missing POSTGRES_PASSWORD}"
cd "$(dirname "$0")"

fail() { echo "THẤT BẠI: $1"; exit 1; }

echo "=== [1/6] Dọn container cũ ==="
docker compose down 2>/dev/null || true
docker rm -f dvdb dvweb 2>/dev/null || true

echo "=== [2/6] Kiểm tra image web ==="
if docker image inspect damn-vulnerable-restaurant-api-game-web >/dev/null 2>&1; then
  echo "Image web đã có."
else
  echo "Chưa có image web -> build (mất vài phút)..."
  docker compose build || fail "build image web"
fi

echo "=== [3/6] Khởi động database ==="
docker run -d --name dvdb --network host \
  -e POSTGRES_USER=admin \
  -e POSTGRES_PASSWORD \
  -e POSTGRES_DB=restaurant \
  postgres:15.4-alpine || fail "khởi động database"

echo "Chờ database sẵn sàng..."
for i in $(seq 1 30); do
  if docker exec dvdb pg_isready -U admin -d restaurant >/dev/null 2>&1; then
    echo "Database sẵn sàng."
    break
  fi
  if [ "$i" -eq 30 ]; then
    echo "--- log database ---"
    docker logs dvdb --tail 20
    fail "database không sẵn sàng sau 60 giây"
  fi
  sleep 2
done

echo "=== [4/6] Khởi động web API ==="
docker run -d --name dvweb --network host \
  -e POSTGRES_USER=admin \
  -e POSTGRES_PASSWORD \
  -e POSTGRES_SERVER=localhost \
  -e POSTGRES_PORT=5432 \
  -e POSTGRES_DB=restaurant \
  damn-vulnerable-restaurant-api-game-web \
  bash -c "alembic upgrade head && uvicorn main:app --host 0.0.0.0 --port 8091 --workers 1" \
  || fail "khởi động web API"

echo "=== [5/6] Chờ API trả về 200 ==="
for i in $(seq 1 30); do
  code=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8091/docs)
  if [ "$code" = "200" ]; then
    break
  fi
  if [ "$i" -eq 30 ]; then
    echo "--- log web API ---"
    docker logs dvweb --tail 30
    fail "API không trả về 200 sau 60 giây"
  fi
  sleep 2
done

echo "=== [6/6] Public port 8091 ==="
if command -v gh >/dev/null 2>&1 && [ -n "${CODESPACE_NAME:-}" ]; then
  if gh codespace ports visibility 8091:public -c "$CODESPACE_NAME" >/dev/null 2>&1; then
    echo "Port 8091 đã Public."
  else
    echo "(Không public tự động được - vào tab Ports set tay.)"
  fi
fi

echo ""
echo "=================================================="
echo "  LAB SẴN SÀNG - /docs trả về 200"
if [ -n "${CODESPACE_NAME:-}" ]; then
  echo "  URL public: https://${CODESPACE_NAME}-8091.app.github.dev"
fi
echo "=================================================="
