{ ... }:

{
  # COSMIC DE — selectable in SDDM next to Hyprland (nixpkgs module registers
  # the cosmic-session package, portal, fonts, polkit, upower, etc.).
  # Rice lives in ~/.config/cosmic, deployed by modules/dotfiles.nix from
  # modules/config/cosmic/ (10 pinned workspaces, horizontal layout, gaps,
  # tiled shadows, active hint). Apply with: sudo nixos-rebuild switch --flake .#nixos
  services.desktopManager.cosmic.enable = true;
}
