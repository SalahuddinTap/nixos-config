{ pkgs, ... }:

{
  # CachyOS kernel (precompiled, optimized)
  boot.kernelPackages = pkgs.linuxPackages_cachyos;

  # NVIDIA proprietary drivers + modesetting for Intel iGPU (Optimus)
  services.xserver.videoDrivers = [ "nvidia" "modesetting" ]; 

  # Enables the 32-bit graphics libraries Steam needs (fixes glXChooseVisual).
  programs.steam.enable = true;
}