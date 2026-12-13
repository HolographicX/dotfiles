{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
        nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
        home-manager.url = "github:nix-community/home-manager/release-26.11";

        stylix = {
          url = "github:nix-community/stylix/release-26.11";
          inputs.nixpkgs.follows = "nixpkgs";
        };

        home-manager.inputs.nixpkgs.follows = "nixpkgs";
        snowfall-lib = {
            url = "github:snowfallorg/lib";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware = {
          url = "github:NixOS/nixos-hardware";
          inputs.nixpkgs.follows = "nixpkgs";
        };

        niri-nix = {
          url = "git+https://codeberg.org/BANanaD3V/niri-nix";
        };
        noctalia = {
          url = "github:noctalia-dev/noctalia";
          inputs.nixpkgs.follows = "nixpkgs";
        };

        noctalia-greeter = {
          url = "github:noctalia-dev/noctalia-greeter";
          inputs.nixpkgs.follows = "nixpkgs";
        };

        zen-browser = {
          url = "github:0xc000022070/zen-browser-flake";
          inputs = {
            # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
            nixpkgs.follows = "nixpkgs";
            home-manager.follows = "home-manager";
          };
        };

        sops-nix.url = "github:Mic92/sops-nix";
        sops-nix.inputs.nixpkgs.follows = "nixpkgs";

        blender-bin.url = "github:edolstra/nix-warez?dir=blender";


    };

    outputs = inputs:
    inputs.snowfall-lib.mkFlake {
        inherit inputs;
        src = ./.;
        snowfall = {
          meta = {
            name = "dotfiles";
            title = "dotfiles";
          };

          namespace = "custom";
        };

        nixConfig = {
            extra-substituters = [
              "https://nixos.org"
              "https://cache.nixos-cuda.org"
              "https://noctalia.cachix.org"
              "https://niri-nix.cachix.org"
            ];
            extra-trusted-public-keys = [
              "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
              "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
              "niri-nix.cachix.org-1:SvFtqpDcf7Sm1SMJdby1/+Y+6f3Yt3/3PMcSTKPJNJ0="
              "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
            ];
        };

        channels-config = {
          allowUnfree = true;
        };

        overlays = with inputs; [
          blender-bin.overlays.default
          niri-nix.overlays.niri-nix
        ];

        homes.modules = with inputs; [
          niri-nix.homeModules.default
          noctalia.homeModules.default
          zen-browser.homeModules.beta
        ];

        systems.modules.nixos = with inputs; [
          niri-nix.nixosModules.default
          stylix.nixosModules.stylix
          home-manager.nixosModules.home-manager
          noctalia-greeter.nixosModules.default
          sops-nix.nixosModules.sops
        ];

        systems.hosts.holographic.modules = with inputs; [
          nixos-hardware.nixosModules.asus-zephyrus-gu603h
        ];

    };
}