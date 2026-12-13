{ config
, lib
, pkgs
, inputs
, ...
}:
with lib;
with lib.custom; let
  cfg = config.desktop.niri;
  settings = import ./_settings.nix {};
  binds = import ./_binds.nix {inherit pkgs;};
  rules = import ./_rules.nix;
  niri-tablet-repo = pkgs.fetchFromGitHub {
    owner = "GGEZUS";
    repo = "niri-tablet";
    rev = "v26.04.20";
    hash = "sha256-9/lU9xTk739oZkehUBVOlS3NH4eAyxow3og1LWpGkOU=";
  };

  niri-tablet = pkgs.niri-unstable.overrideAttrs (previousAttrs: {
      postPatch = (previousAttrs.postPatch or "") + ''
        echo "Applying GGEZUS niri-tablet patches..."
        # Shell globbing automatically applies 0001, 0002, etc. in numerical order
        for patch_file in ${niri-tablet-repo}/pkg/*.patch; do
          echo "Applying $patch_file"
          patch -Np1 < "$patch_file"
        done
      '';
    });

in
{
  options.desktop.niri = with types; {
    enable = mkBoolOpt false "Enable niri";
  };
  config = mkIf cfg.enable {
    programs.niri = {
      enable = true;
      package = niri-tablet;
    };

    home.extraOptions.wayland.windowManager.niri = {
      enable = true;
      settings = settings // {inherit binds;} // rules;
    };

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor = {
          theme = "pkgs.capitaine-cursors";
          size = 18;
          path = pkgs.capitaine-cursors;
        };
      };
    };
    
    home.programs.noctalia = {
      enable = true;
      settings = lib.mkForce {
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };
        wallpaper = {
          enabled = true;
        };
      };
    };

    environment.systemPackages = with pkgs; [
      wl-clipboard
      xwayland-satellite-unstable
    ];
  };
}
