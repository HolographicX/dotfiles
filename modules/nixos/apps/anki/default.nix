{
  options,
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.apps.anki;
in {
  options.apps.anki = with types; {
    enable = mkBoolOpt false "Enable or disable anki";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      anki-bin
    ];

  };
}