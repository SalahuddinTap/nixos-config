{ pkgs, ... }:

{
  # niri scrollable-tiling Wayland compositor — appears in SDDM next to
  # Hyprland and COSMIC (the nixpkgs module registers the session, portals,
  # keyring). User config goes in ~/.config/niri/config.kdl (none deployed).
  programs.niri.enable = true;

  # programs.niri defaults the login session to "niri"; keep COSMIC default.
  services.displayManager.defaultSession = "cosmic";

  # X11 apps (Wine/Sober, games, legacy tools) under niri via xwayland-satellite
  environment.systemPackages = [ pkgs.xwayland-satellite ];
  systemd.user.services.xwayland-satellite = {
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.xwayland-satellite}/bin/xwayland-satellite";
      Restart = "on-failure";
    };
  };
}
