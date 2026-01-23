#!/bin/bash

# 🚀 Script de Inicialização Completa do Sistema de Fechadura
# Este script inicia todos os serviços necessários em paralelo

echo "🔐 Iniciando Sistema Completo de Fechadura..."
echo "==============================================="

# Diretórios dos projetos
BACKEND_DIR="/home/projlds/Documentos/sistema fechadura/backend-student-form-ui"
FRONTEND_DIR="/home/projlds/Documentos/sistema fechadura/Projeto-Fechadura"

# Função para matar processos anteriores
cleanup() {
    echo "🧹 Limpando processos anteriores..."
    pkill -f "npm run start:dev" 2>/dev/null
    pkill -f "python3 model_traing.py" 2>/dev/null
    pkill -f "http.server" 2>/dev/null
    pkill -f "logs-server.js" 2>/dev/null
    pkill -f "vite" 2>/dev/null
    sleep 2
}

# Função para verificar se uma porta está em uso
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null 2>&1; then
        echo "⚠️  Porta $1 está em uso"
        return 1
    else
        echo "✅ Porta $1 está livre"
        return 0
    fi
}

# Cleanup inicial
cleanup

echo ""
echo "🔍 Verificando portas..."
check_port 3001  # NestJS Backend
check_port 3002  # Logs Server
check_port 5174  # Frontend Vite
check_port 8080  # HTTP Server

echo ""
echo "🚀 Iniciando serviços..."

# 1. Backend NestJS (porta 3001)
echo "1️⃣ Iniciando Backend NestJS..."
cd "$BACKEND_DIR"
npm run start:dev &
BACKEND_PID=$!
echo "   Backend PID: $BACKEND_PID"

# 2. Servidor de Logs (porta 3002)
echo "2️⃣ Iniciando Servidor de Logs..."
cd "$BACKEND_DIR"
node logs-server.js &
LOGS_PID=$!
echo "   Logs Server PID: $LOGS_PID"

# 3. Servidor HTTP para interface de logs (porta 8080)
echo "3️⃣ Iniciando Servidor HTTP para Logs Viewer..."
cd "$BACKEND_DIR"
python3 -m http.server 8080 &
HTTP_PID=$!
echo "   HTTP Server PID: $HTTP_PID"

# 4. Training Model Python
echo "4️⃣ Executando Python Model Training..."
cd "$BACKEND_DIR"
python3 model_traing.py &
PYTHON_PID=$!
echo "   Python Training PID: $PYTHON_PID"

# 5. Frontend Vite (porta 5174)
echo "5️⃣ Iniciando Frontend Vite..."
cd "$FRONTEND_DIR"
npm run start:dev &
FRONTEND_PID=$!
echo "   Frontend PID: $FRONTEND_PID"

echo ""
echo "⏳ Aguardando serviços inicializarem..."
sleep 10

echo ""
echo "🌐 Serviços Disponíveis:"
echo "======================================="
echo "🔧 Backend API (NestJS):     https://192.168.1.71:3001"
echo "📊 Logs API:                 http://localhost:3002/logs/access"
echo "🖥️  Logs Interface:          http://localhost:8080/logs-viewer.html"
echo "🎨 Frontend (Vite):          http://localhost:5174"
echo "📚 API Documentation:        https://192.168.1.71:3001/api"
echo "======================================="

echo ""
echo "🎯 Abrindo interfaces principais..."

# Abrir automaticamente as interfaces
sleep 3
xdg-open "http://localhost:5174" 2>/dev/null &
sleep 2
xdg-open "http://localhost:8080/logs-viewer.html" 2>/dev/null &

echo ""
echo "✅ Sistema iniciado com sucesso!"
echo ""
echo "🔧 Para parar todos os serviços, pressione Ctrl+C"
echo "🔧 Ou execute: pkill -f 'npm run start:dev|python3 model_traing.py|http.server|logs-server.js|vite'"

# Função para capturar Ctrl+C e fazer cleanup
trap 'echo ""; echo "🛑 Parando todos os serviços..."; cleanup; exit 0' INT

# Aguardar indefinidamente (até Ctrl+C)
echo ""
echo "🚀 Todos os serviços estão rodando. Pressione Ctrl+C para parar."
wait