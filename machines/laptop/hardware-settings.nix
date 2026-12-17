{ ... }:

{
  hardware.cpu.intel.updateMicrocode = true;

  hardware = { 
    enableAllFirmware = true;
    enableAllHardware = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
