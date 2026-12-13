{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.suites.minimal;
in {
  options.suites.minimal = with types; {
    enable = mkBoolOpt false "Enable the minimal suite";
  };

  config = mkIf cfg.enable {
    system.nix.enable = true;

    hardware.audio.enable = true;
    hardware.networking.enable = true;
    hardware.bt.enable = true;



    services = {
      ssh.enable = true;
      printing.enable = true;
      upower.enable = true;
    };

    security.polkit.enable = true;
    
    system = {
      fonts.enable = true;
      time.enable = true;
      theme.enable = true;
      shell.enable = true;
    };

    desktop = {
      niri.enable = true;
    };

    apps = {
      astronomy.enable = true;
      alacritty.enable = true;
      arduino.enable = true;
      vscodium.enable = true;
      utils.enable = true;
      opencode.enable = true;

      steam.enable = true;
      shotwell.enable = true;
      rapidraw.enable = true;

      rnote.enable = true;
      whisp.enable = true;
      
      orca-slicer.enable = true;
      super-slicer.enable = true;

      zen.enable = true;
      nautilus.enable = true;
      foliate.enable = true;      
      vesktop.enable = true;
      
      tailscale.enable = true;
      blender.enable = true;

      anki.enable = true;
    };

  };
}
