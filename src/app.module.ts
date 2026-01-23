import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { StudentsModule } from './students/students.module';
import { RaspberryModule } from './raspberry/raspberry.module';
import { CadastroModule } from './cadastro/cadastro.module';
import { LogsModule } from './logs/logs.module';
import { MongooseModule } from '@nestjs/mongoose';
import { FilesController } from './files.controller';

@Module({
  imports: [
    MongooseModule.forRoot(
      process.env.MONGODB_URI || 'mongodb://admin:senha123@localhost:27017/meubanco?authSource=admin'
    ),
    StudentsModule,
    RaspberryModule,
    CadastroModule,
    LogsModule
  ],
  controllers: [AppController, FilesController],
  providers: [AppService],
})
export class AppModule {}
