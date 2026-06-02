import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { startLogEmbedder } from './log-embedder/main';

async function bootstrap() {
  await NestFactory.createApplicationContext(AppModule);
  await startLogEmbedder();
}
bootstrap();
