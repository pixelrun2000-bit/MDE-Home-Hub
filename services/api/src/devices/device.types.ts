export type DeviceCapability = 'switch' | 'dimmer' | 'climate' | 'sensor' | 'media' | 'cover';

export interface DeviceRecord {
  id: string;
  name: string;
  room: string;
  kind: string;
  online: boolean;
  capabilities: DeviceCapability[];
  state: Record<string, string | number | boolean>;
  source: 'simulated';
}
