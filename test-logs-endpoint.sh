#!/bin/bash

echo "🔍 Testando endpoint de logs de acesso..."
echo "URL: https://192.168.1.71:3001/logs/access"
echo "----------------------------------------"

# Testa o endpoint
response=$(curl -k -s -w "\nHTTP_CODE:%{http_code}\n" https://192.168.1.71:3001/logs/access)

echo "Resposta do servidor:"
echo "$response"

# Extrai o código HTTP
http_code=$(echo "$response" | grep "HTTP_CODE:" | cut -d':' -f2)

if [ "$http_code" = "200" ]; then
    echo "✅ Endpoint funcionando corretamente!"
else
    echo "❌ Erro no endpoint. Código HTTP: $http_code"
fi