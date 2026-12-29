#!/usr/bin/env bash
# Smoke test sécurité — sessions liées au compte + fail-closed sans secret.
set -u
cd /home/z/my-project
PORT=3123
SECRET=$(openssl rand -hex 32)
EPOCH=$(date +%s)
PHONE1="+22897$(echo $EPOCH | rev | cut -c1-5 | rev)"
PHONE2="+22897$(echo $((EPOCH+7)) | rev | cut -c1-5 | rev)"
echo "== 1. Sans MEDITIKE_SESSION_SECRET (production) : l'inscription doit échouer (fail closed) =="
NODE_ENV=production PORT=$PORT node .next/standalone/server.js >/tmp/srv_nosecret.log 2>&1 &
PID=$!; sleep 5
curl -s -o /dev/null -w "register sans secret → HTTP %{http_code}\n" -X POST "http://127.0.0.1:$PORT/api/auth" \
  -H "Content-Type: application/json" -H "Origin: http://127.0.0.1:$PORT" \
  --data "{\"action\":\"register\",\"phone\":\"$PHONE1\",\"password\":\"Test!Pass2026\",\"fullName\":\"Test Sécurité\"}"
kill $PID 2>/dev/null; wait $PID 2>/dev/null

echo "== 2. Avec secret : inscription, lecture, changement de mot de passe, rejet de l'ancien cookie =="
NODE_ENV=production PORT=$PORT MEDITIKE_SESSION_SECRET=$SECRET node .next/standalone/server.js >/tmp/srv.log 2>&1 &
PID=$!; sleep 5
H=(-H "Content-Type: application/json" -H "Origin: http://127.0.0.1:$PORT")
REG=$(curl -s -D - -o /tmp/reg.json "${H[@]}" -X POST "http://127.0.0.1:$PORT/api/auth" \
  --data "{\"action\":\"register\",\"phone\":\"$PHONE2\",\"password\":\"Test!Pass2026\",\"fullName\":\"Test Sécurité\"}")
echo "$REG" | head -1
COOKIE1=$(echo "$REG" | grep -i "^set-cookie: mt_session=" | sed 's/^[Ss]et-[Cc]ookie: //' | cut -d';' -f1 | tr -d '\r')
echo "cookie 1 reçu : $([ -n "$COOKIE1" ] && echo oui || echo NON)"
curl -s -o /dev/null -w "GET settings (cookie 1) → HTTP %{http_code}\n" -H "Cookie: $COOKIE1" "http://127.0.0.1:$PORT/api/client/settings"
PWD=$(curl -s -D - "${H[@]}" -H "Cookie: $COOKIE1" -X PATCH "http://127.0.0.1:$PORT/api/client/settings" \
  --data '{"action":"change-password","currentPassword":"Test!Pass2026","newPassword":"Nouveau!Pass2026"}')
echo "$PWD" | grep -i "^HTTP/" | head -1
COOKIE2=$(echo "$PWD" | grep -i "^set-cookie: mt_session=" | sed 's/^[Ss]et-[Cc]ookie: //' | cut -d';' -f1 | tr -d '\r')
echo "cookie 2 (réémis) : $([ -n "$COOKIE2" ] && echo oui || echo NON)"
curl -s -o /dev/null -w "GET settings (ANCIEN cookie 1) → HTTP %{http_code}  ← attendu 401\n" -H "Cookie: $COOKIE1" "http://127.0.0.1:$PORT/api/client/settings"
[ -n "$COOKIE2" ] && curl -s -o /dev/null -w "GET settings (nouveau cookie 2) → HTTP %{http_code}  ← attendu 200\n" -H "Cookie: $COOKIE2" "http://127.0.0.1:$PORT/api/client/settings"
echo "== 3. CSRF : origine étrangère sur une route admin → attendu 403 =="
curl -s -o /dev/null -w "admin import avec Origin étranger → HTTP %{http_code}\n" -X POST "http://127.0.0.1:$PORT/api/admin/import" -H "Origin: https://evil.example" -H "Cookie: $COOKIE2"
echo "== 4. Cron sans CRON_SECRET (production) → attendu 401 =="
curl -s -o /dev/null -w "cron refresh-duty → HTTP %{http_code}\n" "http://127.0.0.1:$PORT/api/cron/refresh-duty"
echo "== 5. Recherche médicaments → suggestions + réponse honnête =="
curl -s "http://127.0.0.1:$PORT/api/medications?q=paracet&limit=3" | head -c 300; echo
curl -s -X POST "http://127.0.0.1:$PORT/api/medications" "${H[@]}" --data '{"query":"Amoxicilline 500"}' | head -c 260; echo
kill $PID 2>/dev/null; wait $PID 2>/dev/null
echo "logs serveur :"; grep -i "security\|error" /tmp/srv.log | head -5
