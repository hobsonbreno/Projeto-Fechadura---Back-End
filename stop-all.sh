#!/bin/bash

echo "🛑 === PARANDO TODOS OS SERVIÇOS DO SISTEMA ==="
echo ""

# Função para parar processo com feedback
stop_process() {
    local process_name=$1
    local description=$2
    
    if pkill -f "$process_name" 2>/dev/null; then
        echo "✅ $description: PARADO"
    else
        echo "⚪ $description: não estava rodando"
    fi
}

# Parar processos principais
echo "🔧 Parando serviços do backend..."
stop_process "nest start" "NestJS Backend"
stop_process "npm run start:dev" "NPM Dev Server"

echo ""
echo "📊 Parando serviços auxiliares..."
stop_process "logs-server" "Servidor de Logs"
stop_process "http.server" "Servidor HTTP Python"
stop_process "model_traing.py" "Python Model Training"

echo ""
echo "🎨 Parando frontend..."
stop_process "vite" "Frontend Vite"

echo ""
echo "🐳 Parando containers Docker..."
if docker-compose down 2>/dev/null; then
    echo "✅ Docker containers: PARADOS"
else
    echo "⚪ Docker containers: não estavam rodando"
fi

echo ""
echo "🔍 Verificando processos remanescentes..."
REMAINING=$(ps aux | grep -E "(nest|vite|logs-server|http\.server|model_traing)" | grep -v grep | wc -l)

if [ "$REMAINING" -eq 0 ]; then
    echo "✅ Todos os serviços foram parados com sucesso!"
else
    echo "⚠️  $REMAINING processo(s) ainda em execução:"
    ps aux | grep -E "(nest|vite|logs-server|http\.server|model_traing)" | grep -v grep | awk '{print "   - " $11 " (PID: " $2 ")"}'
    echo ""
    echo "💡 Para forçar a parada, execute:"
    echo "   kill -9 \$(ps aux | grep -E '(nest|vite|logs-server|http\.server|model_traing)' | grep -v grep | awk '{print \$2}')"
fi

echo ""
echo "🔧 Verificando portas..."
PORTS_IN_USE=$(netstat -tlnp 2>/dev/null | grep -E ":3001|:3002|:5174|:8080" | wc -l)

if [ "$PORTS_IN_USE" -eq 0 ]; then
    echo "✅ Todas as portas principais estão livres"
else
    echo "⚠️  Algumas portas ainda estão em uso:"
    netstat -tlnp 2>/dev/null | grep -E ":3001|:3002|:5174|:8080" | awk '{print "   - Porta " $4}'
fi

echo ""
echo "🚀 Para reiniciar o sistema, execute:"
echo "   npm run start:dev"
echo ""
echo "🗂️  Para iniciar apenas o MongoDB:"
echo "   docker-compose up -d mongo"