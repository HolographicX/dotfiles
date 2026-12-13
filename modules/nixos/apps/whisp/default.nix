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
  cfg = config.apps.whisp;
in {
  options.apps.whisp = with types; {
    enable = mkBoolOpt false "Enable or disable whisp";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      whisp
    ];
  };
}