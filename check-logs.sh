#!/bin/bash

echo "🔍 === DIAGNÓSTICO DO SISTEMA DE LOGS ==="
echo ""

# Verificar se o servidor está rodando
if curl -s http://localhost:3002/logs/access > /dev/null 2>&1; then
    echo "✅ Servidor de logs: FUNCIONANDO na porta 3002"
else
    echo "❌ Servidor de logs: NÃO RESPONSIVO"
    exit 1
fi

# Obter estatísticas
RESPONSE=$(curl -s http://localhost:3002/logs/access)
TOTAL=$(echo "$RESPONSE" | jq -r '.totalLogs // 0')
AUTORIZADOS=$(echo "$RESPONSE" | jq -r '.authorizados // 0')
NEGADOS=$(echo "$RESPONSE" | jq -r '.negados // 0')

echo "📊 Total de logs: $TOTAL"
echo "✅ Autorizados: $AUTORIZADOS"
echo "❌ Negados: $NEGADOS"
echo ""

# Mostrar os 3 últimos acessos
echo "🕐 ÚLTIMOS ACESSOS:"
echo "$RESPONSE" | jq -r '.logs[0:3] | .[] | "  \(.timestamp) - \(.usuario) - \(.status)"' 2>/dev/null || echo "  Erro ao processar logs recentes"

echo ""
echo "🌐 Interface disponível em: http://localhost:3002/logs-viewer"
echo "🔄 Auto-refresh configurado para 30 segundos"
echo ""

# Verificar se há dados de hoje
HOJE=$(date '+%Y-%m-%d')
LOGS_HOJE=$(echo "$RESPONSE" | jq -r --arg hoje "$HOJE" '.logs | map(select(.timestamp | startswith($hoje))) | length')

if [ "$LOGS_HOJE" -gt 0 ]; then
    echo "✅ $LOGS_HOJE logs de hoje ($HOJE)"
else
    echo "⚠️  Nenhum log de hoje ($HOJE) - verificar se o sistema está ativo"
fi