import { Body, Controller, Get, Param, Patch } from '@nestjs/common';
import { DeviceCommandDto } from './dto/device-command.dto';
import { DevicesService } from './devices.service';

@Controller('devices')
export class DevicesController {
  constructor(private readonly devices: DevicesService) {}

  @Get()
  list() {
    return this.devices.list();
  }

  @Get(':id')
  get(@Param('id') id: string) {
    return this.devices.get(id);
  }

  @Patch(':id/commands')
  command(@Param('id') id: string, @Body() dto: DeviceCommandDto) {
    return this.devices.command(id, dto);
  }
}
