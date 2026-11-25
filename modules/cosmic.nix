{ ... }:

{
  # COSMIC DE — selectable in SDDM next to Hyprland (nixpkgs module registers
  # the cosmic-session package, portal, fonts, polkit, upower, etc.).
  # Rice later lives in ~/.config/cosmic (not managed by home-manager yet).
  services.desktopManager.cosmic.enable = true;
}
