const express = require('express');
const cors = require('cors');
const { exec } = require('child_process');
const fs = require('fs');
const csv = require('csv-parser');
const { promisify } = require('util');

const execAsync = promisify(exec);
const app = express();
const port = 3002;

app.use(cors());
app.use(express.json());

// Servir o arquivo HTML do visualizador
app.get('/logs-viewer', (req, res) => {
    const path = require('path');
    const filePath = path.join(__dirname, 'logs-viewer.html');
    res.sendFile(filePath, (err) => {
        if (err) {
            console.error('Erro ao servir logs-viewer.html:', err);
            res.status(404).send('Arquivo não encontrado');
        }
    });
});

// Endpoint para logs de acesso
app.get('/logs/access', async (req, res) => {
    // Headers anti-cache
    res.set({
        'Cache-Control': 'no-cache, no-store, must-revalidate',
        'Pragma': 'no-cache',
        'Expires': '0'
    });
    
    const csvFilePath = './access_logs.csv';
    
    try {
        console.log('🔍 Baixando logs do Raspberry Pi...');
        
        // Executa o comando scp para baixar o arquivo do Raspberry Pi
        await execAsync(`sshpass -p "raspi" scp raspberrypi@192.168.1.137:/home/raspberrypi/Desktop/Face_Recognition/log_acessos.csv ${csvFilePath}`);
        
        // Debug: verificar o arquivo baixado
        console.log('📁 Arquivo baixado, verificando conteúdo...');
        const { stdout } = await execAsync(`head -5 ${csvFilePath}`);
        console.log('🔍 Primeiras linhas do CSV:', stdout);
        
        // Lê e processa o arquivo CSV
        const logs = await parseCSVFile(csvFilePath);
        
        // Debug: verificar dados processados
        console.log(`📊 Debug: Total de ${logs.length} logs processados`);
        if (logs.length > 0) {
            console.log(`🔍 Primeiro log processado: ${logs[0].timestamp} - ${logs[0].usuario}`);
            console.log(`🔍 Último log processado: ${logs[logs.length - 1].timestamp} - ${logs[logs.length - 1].usuario}`);
        }
        
        // Calcula estatísticas
        const authorizados = logs.filter(log => log.status === 'Autorizado').length;
        const negados = logs.filter(log => log.status === 'Negado').length;
        
        const result = {
            message: 'Logs de acesso obtidos com sucesso',
            timestamp: new Date().toISOString(),
            totalLogs: logs.length,
            authorizados,
            negados,
            logs: logs.sort((a, b) => {
                // Parsing mais robusto da data YYYY-MM-DD HH:mm:ss
                const parseDate = (dateStr) => {
                    // Remove espaços extras e garante formato correto
                    const cleaned = dateStr.trim();
                    const parts = cleaned.split(' ');
                    if (parts.length !== 2) return new Date(0); // Fallback para data inválida
                    
                    const datePart = parts[0]; // YYYY-MM-DD
                    const timePart = parts[1]; // HH:mm:ss
                    
                    // Criar data no formato ISO
                    const isoDate = `${datePart}T${timePart}.000Z`;
                    const date = new Date(isoDate);
                    
                    // Validar se a data é válida
                    return isNaN(date.getTime()) ? new Date(0) : date;
                };
                
                const dateA = parseDate(a.timestamp);
                const dateB = parseDate(b.timestamp);
                
                return dateB.getTime() - dateA.getTime(); // Mais recente primeiro
            })
        };
        
        console.log(`✅ ${result.totalLogs} logs processados (${result.authorizados} autorizados, ${result.negados} negados)`);
        
        // Debug: verificar ordenação final
        if (result.logs.length > 0) {
            console.log(`📅 Após ordenação - Mais recente: ${result.logs[0].timestamp} - ${result.logs[0].usuario}`);
            console.log(`📅 Após ordenação - Segundo: ${result.logs[1]?.timestamp} - ${result.logs[1]?.usuario}`);
            console.log(`📅 Após ordenação - Mais antigo: ${result.logs[result.logs.length - 1].timestamp}`);
            
            // Verificar logs de hoje especificamente
            const hoje = '2026-01-22';
            const logsHoje = result.logs.filter(log => log.timestamp.startsWith(hoje));
            console.log(`🎯 Logs de hoje (${hoje}): ${logsHoje.length} encontrados`);
            if (logsHoje.length > 0) {
                console.log(`🕐 Mais recente hoje: ${logsHoje[0].timestamp}`);
            }
        }
        
        res.json(result);
        
    } catch (error) {
        console.error(`❌ Erro ao buscar logs: ${error.message}`);
        res.status(500).json({
            message: 'Erro ao obter logs de acesso',
            totalLogs: 0,
            authorizados: 0,
            negados: 0,
            logs: [],
            error: error.message
        });
    }
});

// Função para processar o arquivo CSV
function parseCSVFile(filePath) {
    return new Promise((resolve, reject) => {
        const logs = [];
        
        fs.createReadStream(filePath)
            .pipe(csv()) // CSV COM cabeçalho padrão
            .on('data', (row) => {
                if (row.timestamp && row.usuario && row.status) {
                    logs.push({
                        timestamp: row.timestamp.trim(),
                        usuario: row.usuario.trim(),
                        status: row.status.trim()
                    });
                }
            })
            .on('end', () => {
                console.log(`📊 CSV processado: ${logs.length} logs encontrados`);
                if (logs.length > 0) {
                    console.log(`📅 Primeiro registro: "${logs[0].timestamp}" - ${logs[0].usuario}`);
                    console.log(`📅 Último registro: "${logs[logs.length - 1].timestamp}" - ${logs[logs.length - 1].usuario}`);
                }
                resolve(logs);
            })
            .on('error', (error) => {
                console.error('❌ Erro ao processar CSV:', error);
                reject(error);
            });
    });
}

app.listen(port, () => {
    console.log(`🚀 Servidor de logs rodando em http://localhost:${port}`);
    console.log(`📊 Endpoint: http://localhost:${port}/logs/access`);
});