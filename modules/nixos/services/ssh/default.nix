{
  options,
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.ssh;
in {
  options.services.ssh = with types; {
    enable = mkBoolOpt false "Enable ssh";
  };

  config = mkIf cfg.enable {
    services.openssh = {
      enable = true;
      ports = [22];
      settings.PermitRootLogin = "prohibit-password";
      allowSFTP = true;
    };

    users.users = let 
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGs9rB/n6Rkwd329cRpsDnWMPjpuQt7oUYjZdGrKtMJw";
    in
    {
      root.openssh.authorizedKeys.keys = [
        publicKey
      ];
      ${config.user.name}.openssh.authorizedKeys.keys = [
        publicKey
      ];
    };

    home.file.".ssh/config".text = ''
      Host *
        IdentityFile ~/.ssh/id_ed25519
        AddKeysToAgent yes

      Host purdue-jump
          HostName data.cs.purdue.edu
          User sseksar

      Host xinu02
          HostName xinu02.cs.purdue.edu
          User sseksar
          ProxyJump purdue-jump
          ControlMaster auto
          ControlPath ~/.ssh/cm-%r@%h:%p
          ControlPersist 10m
    '';

  };
}