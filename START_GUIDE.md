# 🔐 Sistema de Fechadura - Scripts de Inicialização

## 🚀 Como Usar

### 1️⃣ **Comando Principal (Recomendado)**
```bash
npm run start:dev
```
**O que faz:**
- ✅ Inicia Backend NestJS (porta 3001)
- ✅ Executa Python Model Training (`model_traing.py`)
- ✅ Inicia Servidor de Logs (porta 3002)
- ✅ Inicia HTTP Server para interface (porta 8080)
- ✅ Inicia Frontend Vite (porta 5174)

### 2️⃣ **Comando Completo com Interface**
```bash
npm run start:dev:all
```
**O que faz:**
- ✅ Tudo do comando anterior
- ✅ Abre automaticamente o navegador
- ✅ Melhor feedback visual
- ✅ Verificação de portas

### 3️⃣ **Apenas Backend NestJS** (se precisar)
```bash
npm run start:dev:nest
```

## 🌐 **URLs dos Serviços**

| Serviço | URL | Descrição |
|---------|-----|-----------|
| 🎨 **Frontend** | http://localhost:5174 | Interface principal do usuário |
| 📊 **Logs Interface** | http://localhost:8080/logs-viewer.html | Visualização dos logs de acesso |
| 🔧 **Backend API** | https://192.168.1.71:3001 | API principal do sistema |
| 📚 **Documentação** | https://192.168.1.71:3001/api | Swagger API docs |
| 🔌 **Logs API** | http://localhost:3002/logs/access | Endpoint dos logs |

## ⚡ **Início Rápido**

```bash
# 1. Navegar para o diretório
cd "/home/projlds/Documentos/sistema fechadura/backend-student-form-ui"

# 2. Iniciar sistema completo
npm run start:dev

# 3. Aguardar inicialização (10-15 segundos)

# 4. Acessar:
# - Frontend: http://localhost:5174
# - Logs: http://localhost:8080/logs-viewer.html
```

## 🛑 **Para Parar os Serviços**

```bash
# Parar tudo
pkill -f "npm run start:dev|python3 model_traing.py|http.server|logs-server.js|nest start|vite"

# Ou usar Ctrl+C no terminal onde rodou o comando
```

## 🔧 **Scripts Disponíveis**

| Script | Comando | Uso |
|--------|---------|-----|
| 🚀 **Desenvolvimento** | `npm run start:dev` | Inicia todo o sistema |
| 🌟 **Completo** | `npm run start:dev:all` | Sistema + interface automática |
| 🔧 **Apenas Backend** | `npm run start:dev:nest` | Só o NestJS |
| 📦 **Build** | `npm run build` | Compilar para produção |

## ✅ **Verificação do Sistema**

Após executar `npm run start:dev`, verifique se todos os serviços estão rodando:

1. ✅ **Frontend**: http://localhost:5174 (deve carregar a interface)
2. ✅ **Logs Interface**: http://localhost:8080/logs-viewer.html (clique em "Carregar Logs")
3. ✅ **API**: https://192.168.1.71:3001/api (documentação Swagger)

## 🎯 **Fluxo de Desenvolvimento**

1. **Primeira vez**:
   ```bash
   npm install
   npm run start:dev
   ```

2. **Desenvolvimento diário**:
   ```bash
   npm run start:dev
   # Aguardar inicialização
   # Desenvolver normalmente
   ```

3. **Parar para o dia**:
   ```bash
   Ctrl+C
   ```

## 🚨 **Solução de Problemas**

### **Porta em uso:**
```bash
# Verificar quais portas estão ocupadas
lsof -i :3001 -i :3002 -i :5174 -i :8080

# Matar processos específicos
pkill -f "nest start"
pkill -f "vite"
pkill -f "http.server"
```

### **Permissão negada:**
```bash
chmod +x start-all.sh
chmod +x dev-start.sh
```

### **Dependências:**
```bash
npm install
cd "../Projeto-Fechadura" && npm install
```

---

🎉 **Sistema pronto para uso!** Agora `npm run start:dev` inicia tudo automaticamente!