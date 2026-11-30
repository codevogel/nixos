{
  lib,
  config,
  pkgs,
  ...
}:

{
  config = lib.mkIf config.my.features.system.stylix.enable {
    stylix = {
      enable = true;
      base16Scheme = ./kanagawa.yaml;
      image = ./codevogel.png;

      fonts = {
        sizes.applications = lib.mkDefault 12;

        serif = {
          package = pkgs.roboto-serif;
          name = "Roboto Serif";
        };

        sansSerif = {
          package = pkgs.plus-jakarta-sans;
          name = "Plus Jakarta Sans";
        };

        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetbrainsMono Nerd Font Mono";
        };

        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
      };
    };

    home-manager.sharedModules = [
      {
        stylix.targets = {
          waybar.addCss = false;
          rofi.enable = false;
          firefox.colorTheme.enable = true;
          firefox.profileNames = [ "codevogel" ];
        };
      }
    ];

  };
}
