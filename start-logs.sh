#!/bin/bash

echo "🚀 === INICIANDO SISTEMA DE LOGS ==="
echo ""

# Parar qualquer instância anterior
pkill -f logs-server 2>/dev/null

# Aguardar um momento
sleep 2

# Verificar se a porta está livre
if netstat -tlnp 2>/dev/null | grep -q :3002; then
    echo "⚠️  Porta 3002 ainda em uso, tentando liberar..."
    pkill -9 -f logs-server 2>/dev/null
    sleep 2
fi

# Iniciar o servidor
echo "🔄 Iniciando servidor na porta 3002..."
node logs-server.js &

# Aguardar o servidor inicializar
sleep 3

# Verificar se o servidor está funcionando
if curl -s http://localhost:3002/logs-viewer > /dev/null 2>&1; then
    echo "✅ Servidor iniciado com sucesso!"
    echo "🌐 Interface disponível em: http://localhost:3002/logs-viewer"
    echo "📊 API disponível em: http://localhost:3002/logs/access"
    echo ""
    echo "💡 Dicas:"
    echo "  - Recarregue a página se não aparecer dados imediatamente"
    echo "  - O auto-refresh acontece a cada 30 segundos"
    echo "  - Use Ctrl+Shift+R para recarregar sem cache"
else
    echo "❌ Falha ao iniciar o servidor"
    exit 1
fi

echo ""
echo "🔍 Status dos processos:"
ps aux | grep -E "(node|logs-server)" | grep -v grep | head -3