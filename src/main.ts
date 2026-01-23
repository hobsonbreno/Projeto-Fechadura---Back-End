

import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { join } from 'path';
import { NestExpressApplication } from '@nestjs/platform-express';

async function bootstrap() {
  // Para desenvolvimento, usar HTTP ao invés de HTTPS
  const app = await NestFactory.create<NestExpressApplication>(AppModule);
  
  app.enableCors({
    origin: ['http://localhost:5174', 'http://localhost:5173', 'http://localhost:5176', 'http://localhost:5177', 'http://localhost:5178', 'http://localhost:5180'], // Permitir origens do frontend
    credentials: true
  });

  // Expor a pasta uploads como estática
  app.useStaticAssets(join(__dirname, '..', 'uploads'), { prefix: '/uploads/' });

  // Configuração do Swagger
  const config = new DocumentBuilder()
    .setTitle('API Students')
    .setDescription('Documentação da API de Students')
    .setVersion('1.0')
    .build();
  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api', app, document);

  await app.listen(3001);
  console.log('✅ HTTP ativo em http://localhost:3001');
  console.log('📚 Swagger disponível em http://localhost:3001/api');
  console.log('🖼️  Imagens disponíveis em http://localhost:3001/uploads/NOME_DO_ALUNO/NOME_DA_IMAGEM');
  console.log('🔄 CORS configurado para portas 5173, 5174, 5176, 5177, 5178, 5180');
}
bootstrap();

