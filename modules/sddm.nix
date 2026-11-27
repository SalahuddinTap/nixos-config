{ pkgs, ... }:

let
  # Vendored SilentSDDM theme (github.com/uiriansan/SilentSDDM) — SDDM reads
  # themes from the system profile, so this can't live in home-manager.
  silentSddm = pkgs.runCommand "silent-sddm-1.5.0" { } ''
    theme=$out/share/sddm/themes/silent
    mkdir -p "$theme"
    cp -r ${./config/sddm/silent}/. "$theme/"
    chmod -R u+w "$theme" # store copies are read-only
    # Live wallpaper, not a copy: theme resolves "backgrounds/wallpaper.jpg"
    ln -s /home/salahuddin/wallpaper/wallpaper.jpg "$theme/backgrounds/wallpaper.jpg"
  '';
in
{
  environment.systemPackages = [
    silentSddm
    pkgs.bibata-cursors # cursor theme for the greeter (none was installed)
  ];

  # SDDM's greeter runs as the "sddm" user; let it traverse to the wallpaper
  # (711 = traverse-only, no listing). Runs as root at every rebuild.
  system.activationScripts.sddmWallpaperPerm = ''
    chmod 711 /home/salahuddin
  '';

  services.displayManager.sddm = {
    theme = "silent";
    # Qt modules the theme needs (virtual keyboard, media, svg, image formats)
    extraPackages = with pkgs.qt6; [
      qtvirtualkeyboard
      qtmultimedia
      qtsvg
      qtimageformats
    ];
    settings = {
      General = {
        InputMethod = "qtvirtualkeyboard";
        GreeterEnvironment = "QML2_IMPORT_PATH=/run/current-system/sw/share/sddm/themes/silent/components/,QT_IM_MODULE=qtvirtualkeyboard";
      };
      Theme = {
        CursorTheme = "Bibata-Modern-Ice";
        CursorSize = 24;
      };
    };
  };
}
