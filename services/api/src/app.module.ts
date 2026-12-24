import { Module } from '@nestjs/common';
import { HealthModule } from './health/health.module';
import { DevicesModule } from './devices/devices.module';

@Module({
  imports: [HealthModule, DevicesModule],
})
export class AppModule {}
