import { Module } from '@nestjs/common';
import { HealthModule } from './health/health.module';
import { DevicesModule } from './devices/devices.module';
import { PrismaModule } from './prisma/prisma.module';

@Module({
  imports: [PrismaModule, HealthModule, DevicesModule],
})
export class AppModule {}
