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
  cfg = config.apps.rnote;
in {
  options.apps.rnote = with types; {
    enable = mkBoolOpt false "Enable or disable rnote";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      rnote
    ];

  };
}