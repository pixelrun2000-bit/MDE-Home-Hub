import { IsIn, IsOptional, IsString, Max, Min, IsInt, IsBoolean } from 'class-validator';

export class DeviceCommandDto {
  @IsString()
  @IsIn(['switch.set', 'dimmer.set'])
  command!: string;

  @IsOptional()
  @IsBoolean()
  on?: boolean;

  @IsOptional()
  @IsInt()
  @Min(0)
  @Max(100)
  brightness?: number;
}
