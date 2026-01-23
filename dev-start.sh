#!/bin/bash

# 🔐 Script Simplificado - Substitui npm run start:dev
# Executa apenas os serviços principais para desenvolvimento

BACKEND_DIR="/home/projlds/Documentos/sistema fechadura/backend-student-form-ui"
FRONTEND_DIR="/home/projlds/Documentos/sistema fechadura/Projeto-Fechadura"

echo "🔐 Iniciando Sistema de Desenvolvimento..."

# Cleanup
pkill -f "npm run start:dev" 2>/dev/null
pkill -f "python3 model_traing.py" 2>/dev/null
pkill -f "http.server" 2>/dev/null
pkill -f "logs-server.js" 2>/dev/null
sleep 2

cd "$BACKEND_DIR"

# 1. Backend NestJS
echo "🚀 Iniciando Backend NestJS..."
nest start --watch &

# 2. Python Model Training
echo "🤖 Executando Python Model Training..."
python3 model_traing.py &

# 3. Servidor de Logs
echo "📊 Iniciando Servidor de Logs..."
node logs-server.js &

# 4. Servidor HTTP
echo "🌐 Iniciando HTTP Server..."
python3 -m http.server 8080 &

# 5. Frontend (em paralelo)
echo "🎨 Iniciando Frontend..."
cd "$FRONTEND_DIR"
npm run start:dev &

cd "$BACKEND_DIR"

echo ""
echo "✅ Serviços iniciados!"
echo "🌐 Frontend: http://localhost:5174"
echo "📊 Logs: http://localhost:8080/logs-viewer.html"
echo "🔧 Backend: https://192.168.1.71:3001"

# Aguardar que os processos terminem ou Ctrl+C
trap 'echo "🛑 Parando serviços..."; pkill -f "npm run start:dev|python3 model_traing.py|http.server|logs-server.js|nest start"; exit 0' INT

wait