#!/bin/bash

echo "🔍 Testando sistema de logs..."
echo ""

# Testar se o servidor está rodando
if curl -s http://localhost:3002/logs/access > /dev/null 2>&1; then
    echo "✅ Servidor de logs: FUNCIONANDO"
else
    echo "❌ Servidor de logs: NÃO RESPONSIVO"
fi

# Testar se a interface está acessível
if curl -s http://localhost:3002/logs-viewer > /dev/null 2>&1; then
    echo "✅ Interface web: FUNCIONANDO"
else
    echo "❌ Interface web: NÃO ACESSÍVEL"
fi

# Verificar processos relacionados
echo ""
echo "📊 Processos ativos:"
ps aux | grep -E "(node|logs-server)" | grep -v grep | while read line; do
    echo "  🔄 $line"
done

echo ""
echo "🌐 Acesse: http://localhost:3002/logs-viewer"
echo "🔄 Auto-refresh configurado para 30 segundos"
echo "📱 Use o botão 'Atualizar Agora' para refresh manual"