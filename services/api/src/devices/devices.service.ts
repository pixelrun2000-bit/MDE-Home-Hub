import { Injectable, NotFoundException, UnprocessableEntityException } from '@nestjs/common';
import { DeviceCommandDto } from './dto/device-command.dto';
import { DeviceRecord } from './device.types';

@Injectable()
export class DevicesService {
  // In-memory simulated records only. Replace with persistent storage and adapters
  // before connecting physical devices.
  private readonly devices: DeviceRecord[] = [
    { id: 'light-living-01', name: 'Living room lights', room: 'Living room', kind: 'light', online: true, capabilities: ['switch', 'dimmer'], state: { on: true, brightness: 70 }, source: 'simulated' },
    { id: 'plug-tv-01', name: 'TV socket', room: 'Living room', kind: 'plug', online: true, capabilities: ['switch'], state: { on: false }, source: 'simulated' },
    { id: 'climate-bedroom-01', name: 'Bedroom AC', room: 'Bedroom', kind: 'climate', online: false, capabilities: ['climate'], state: { on: false, targetTemperature: 24 }, source: 'simulated' },
  ];

  list() {
    return { items: this.devices, mode: 'simulation' as const };
  }

  get(id: string) {
    const device = this.devices.find((item) => item.id === id);
    if (!device) throw new NotFoundException('Device not found');
    return device;
  }

  command(id: string, dto: DeviceCommandDto) {
    const device = this.get(id);
    if (!device.online) throw new UnprocessableEntityException('Device is offline');
    if (dto.command === 'switch.set') {
      if (!device.capabilities.includes('switch')) throw new UnprocessableEntityException('Unsupported capability: switch');
      if (typeof dto.on !== 'boolean') throw new UnprocessableEntityException('The on field is required');
      device.state.on = dto.on;
    }
    if (dto.command === 'dimmer.set') {
      if (!device.capabilities.includes('dimmer')) throw new UnprocessableEntityException('Unsupported capability: dimmer');
      if (typeof dto.brightness !== 'number') throw new UnprocessableEntityException('The brightness field is required');
      device.state.brightness = dto.brightness;
    }
    return { accepted: true, mode: 'simulation' as const, device };
  }
}
