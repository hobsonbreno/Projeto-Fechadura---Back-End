# 🔐 Sistema de Logs de Acesso - Uso Rápido

## 🎯 Como Usar o Sistema de Logs

### 1. 🚀 Iniciar o Servidor Backend
```bash
cd "/home/projlds/Documentos/sistema fechadura/backend-student-form-ui"
npm run start:dev
```
O servidor estará rodando em: https://192.168.1.71:3001

### 2. 🌐 Abrir a Interface Visual
```bash
# Iniciar servidor web simples
python3 -m http.server 8080

# Abrir no navegador
http://localhost:8080/logs-viewer.html
```

### 3. 📊 Usar a Interface
1. Clique no botão **"Carregar Logs de Acesso"**
2. Aguarde o download dos logs do Raspberry Pi
3. Visualize as estatísticas e a lista de logs
4. O sistema atualiza automaticamente a cada 30 segundos

### 4. 🧪 Teste Manual via API
```bash
# Testar o endpoint diretamente
curl -k -X GET https://192.168.1.71:3001/logs/access

# Ou executar o script de teste
./test-logs-endpoint.sh
```

## 📱 Acesso Direto
- **Backend API**: https://192.168.1.71:3001/logs/access
- **Frontend**: http://localhost:8080/logs-viewer.html
- **Documentação**: https://192.168.1.71:3001/api

## 🎉 Pronto!
Agora você tem uma interface visual moderna para consultar os logs de acesso da fechadura facial, sem precisar usar comandos SSH manuais!