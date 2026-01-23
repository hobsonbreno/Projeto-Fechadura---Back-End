# 📊 Sistema de Logs de Acesso - Documentação

## 🎯 Objetivo
Sistema para visualização dos logs de acesso do sistema de fechadura facial, permitindo consultar de forma visual e prática os dados que antes eram acessados apenas por comandos SSH.

## 🚀 Funcionalidades Implementadas

### Backend (NestJS)

#### 1. Endpoint de Logs de Acesso
- **URL**: `GET /logs/access`
- **Porta**: 3001 (HTTPS)
- **Funcionalidade**: Baixa o arquivo CSV do Raspberry Pi e processa os dados

#### 2. Implementações
- ✅ **LogsService**: Serviço que gerencia a obtenção dos logs
- ✅ **LogsController**: Controller com endpoint para logs de acesso
- ✅ **AccessLogDto**: Interface TypeScript para tipagem
- ✅ **Processamento CSV**: Parser automático do arquivo de logs
- ✅ **Estatísticas**: Calcula total, autorizados e negados

#### 3. Fluxo de Funcionamento
1. Cliente faz requisição para `/logs/access`
2. Servidor executa comando `sshpass -p "raspi" scp ...` para baixar CSV
3. Arquivo CSV é processado e parseado
4. Estatísticas são calculadas
5. Dados são retornados ordenados por data mais recente

### Frontend (HTML/JS)

#### 1. Interface Visual
- ✅ **Design Responsivo**: Interface moderna e adaptativa
- ✅ **Cards de Estatísticas**: Total, Autorizados, Negados
- ✅ **Lista de Logs**: Visualização ordenada por data
- ✅ **Status Visual**: Cores diferenciadas (Verde/Vermelho)
- ✅ **Auto-refresh**: Atualização automática a cada 30 segundos

#### 2. Funcionalidades
- 🔄 **Carregamento**: Botão para carregar/atualizar logs
- ⏳ **Loading State**: Indicador visual de carregamento
- ❌ **Error Handling**: Tratamento e exibição de erros
- 📱 **Mobile Friendly**: Design responsivo para dispositivos móveis

## 🛠️ Dependências Instaladas

```bash
npm install csv-parser  # Parser para arquivos CSV
sudo apt install sshpass # SSH com senha via linha de comando
```

## 📁 Estrutura de Arquivos

```
src/
├── logs/
│   ├── dto/
│   │   └── access-log.dto.ts      # Interfaces TypeScript
│   ├── logs.controller.ts          # Controller com endpoints
│   ├── logs.service.ts            # Lógica de negócio
│   └── logs.module.ts             # Módulo NestJS
├── app.module.ts                  # Módulo principal (updated)
└── main.ts                        # Configuração HTTPS na porta 3001

Frontend:
├── logs-viewer.html               # Interface visual completa
└── test-logs-endpoint.sh          # Script de teste do endpoint
```

## 🔧 Como Usar

### 1. Backend
O servidor já está configurado e rodando em:
- **HTTPS**: https://192.168.1.71:3001
- **Swagger**: https://192.168.1.71:3001/api
- **Logs Endpoint**: https://192.168.1.71:3001/logs/access

### 2. Frontend
Acesse a interface visual através de:
- **Arquivo HTML**: logs-viewer.html
- **Servidor local**: http://localhost:8080/logs-viewer.html

### 3. Teste Manual
```bash
# Testar endpoint via curl
curl -k -X GET https://192.168.1.71:3001/logs/access

# Executar script de teste
./test-logs-endpoint.sh
```

## 📊 Exemplo de Resposta da API

```json
{
  "message": "Logs de acesso obtidos com sucesso",
  "totalLogs": 142,
  "authorizados": 85,
  "negados": 57,
  "logs": [
    {
      "timestamp": "2026-01-22 13:59:32",
      "usuario": "Gabriel_Barbosa_Pinheiro",
      "status": "Autorizado"
    },
    {
      "timestamp": "2026-01-22 13:59:10",
      "usuario": "Gabriel_Barbosa",
      "status": "Autorizado"
    }
    // ... mais logs ordenados por data (mais recente primeiro)
  ]
}
```

## 🎨 Características da Interface

- **🎨 Design Moderno**: Gradientes e sombras suaves
- **📊 Cards de Estatísticas**: Visualização rápida dos números
- **🔍 Logs Detalhados**: Timestamp, usuário e status
- **🎯 Status Visual**: 
  - Verde para "Autorizado"
  - Vermelho para "Negado"
- **📱 Responsivo**: Funciona em desktop e mobile
- **⏰ Auto-refresh**: Atualização automática

## 🚀 Vantagens da Nova Implementação

### ✅ Antes (Manual)
```bash
scp raspberrypi@192.168.1.137:/home/raspberrypi/Desktop/Face_Recognition/log_acessos.csv /app/log_acessos.csv
# Inserir senha: raspi
cat /app/log_acessos.csv
```

### 🎯 Agora (Automatizado)
- 🖱️ **Um clique**: Botão para carregar logs
- 📊 **Estatísticas**: Cálculos automáticos
- 🎨 **Visual**: Interface amigável e colorida
- 🔄 **Tempo real**: Auto-refresh a cada 30s
- 📱 **Acessível**: Funciona de qualquer dispositivo

## 🔒 Segurança

- ✅ **HTTPS**: Comunicação criptografada
- ✅ **CORS**: Configurado para requisições seguras
- ✅ **SSH Keys**: Autenticação com senha (pode ser melhorado com chaves)

## 📈 Próximas Melhorias Sugeridas

1. **🔐 Autenticação**: Login para acessar os logs
2. **📊 Dashboard**: Gráficos e métricas avançadas
3. **🔍 Filtros**: Por data, usuário, status
4. **📱 PWA**: App instalável no celular
5. **🔔 Alertas**: Notificações para tentativas negadas
6. **💾 Banco de Dados**: Persistir logs localmente

## 🎉 Conclusão

A implementação foi bem-sucedida, transformando um processo manual em uma interface moderna e funcional. O sistema agora permite:

- ✅ Visualização rápida e intuitiva dos logs
- ✅ Estatísticas em tempo real
- ✅ Interface responsiva e moderna
- ✅ Atualização automática
- ✅ Tratamento de erros
- ✅ API RESTful documentada

**Status**: ✅ Implementação Completa e Funcional