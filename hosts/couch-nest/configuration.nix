# couch-nest: Dell XPS 15 9560 (i7-7700HQ + Intel HD 630, GTX 1050 Mobile).
{
  lib,
  config,
  pkgs,
  ...
}:

{
  imports = [
    ../common.nix
    ./hardware-configuration.nix
  ];

  my.features.system.hyprland.waybar.laptopModules.enable = true;
  my.features.system.nvidia.enable = true;

  # Fresh install from the 26.11 ISO; never bump this afterwards.
  system.stateVersion = "26.11";

  # The GTX 1050 is Pascal: the open kernel module does not support it, and
  # drivers newer than the 580 series dropped Pascal, so pin the legacy branch
  # instead of the `beta` default from modules/nixos-modules/system/nvidia.nix.
  hardware.nvidia = {
    open = false;
    package = lib.mkForce config.boot.kernelPackages.nvidiaPackages.legacy_580;
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true; # `nvidia-offload <program>` runs it on the GTX 1050
      };
      # Verify on the machine with `lspci | grep -E 'VGA|3D'` (00:02.0 -> PCI:0:2:0).
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # With offload the desktop runs on the Intel iGPU, so don't point GL and
  # VA-API at NVIDIA for every program (the nvidia and hyprland modules set that).
  environment.variables = {
    __GLX_VENDOR_LIBRARY_NAME = lib.mkForce "mesa";
    LIBVA_DRIVER_NAME = lib.mkForce "iHD";
  };
  hardware.graphics.extraPackages = [ pkgs.intel-media-driver ];

  # Keeps the 7700HQ from cooking itself.
  services.thermald.enable = true;

  networking.hostName = "couch-nest";
}
