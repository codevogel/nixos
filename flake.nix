{
  description = "Nixos config flake";

  inputs = {
    # nixpkgs, the package collection used for nixos
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # nixos-wsl, a collection of nixos modules for wsl
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # home-manager, a nixos module for managing user environments
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nestvim = {
      url = "github:codevogel/nestvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nix user repository, contains a lot of nix packages and modules that are not in nixpkgs
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # stylix, a theming framework for nixos and home-manager
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # gazelle, a TUI for NetworkManager
    gazelle = {
      url = "github:Zeus-Deus/gazelle-tui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # sops-nix, a nixos module for managing secrets
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-claude-code.url = "github:ryoppippi/nix-claude-code";
  };

  outputs =
    {
      self,
      nixpkgs,
      stylix,
      sops-nix,
      nestvim,
      nix-claude-code,
      ...
    }@inputs:
    {

      packages.x86_64-linux = {
        nestvim = nestvim.packages.x86_64-linux.default;
        dev = nestvim.packages.x86_64-linux.dev;
      };

      nixosConfigurations = {
        home-nest = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs self; };
          modules = [
            ./hosts/home-nest/configuration.nix
            stylix.nixosModules.stylix
            sops-nix.nixosModules.sops
            {
              nixpkgs.overlays = [
                nix-claude-code.overlays.default
              ];

              nixpkgs.config.allowUnfreePredicate =
                pkg:
                builtins.elem (nixpkgs.lib.getName pkg) [
                  "claude"
                ];
            }
          ];
        };

        home-nest-wsl = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs self; };
          modules = [
            ./hosts/home-nest/wsl/configuration.nix
            stylix.nixosModules.stylix
            sops-nix.nixosModules.sops
          ];
        };

        work-nest = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs self; };
          modules = [
            ./hosts/work-nest/configuration.nix
            stylix.nixosModules.stylix
            sops-nix.nixosModules.sops
            {
              nixpkgs.overlays = [
                nix-claude-code.overlays.default
              ];

              nixpkgs.config.allowUnfreePredicate =
                pkg:
                builtins.elem (nixpkgs.lib.getName pkg) [
                  "claude"
                ];
            }
          ];
        };

        couch-nest = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs self; };
          modules = [
            ./hosts/couch-nest/configuration.nix
            stylix.nixosModules.stylix
            sops-nix.nixosModules.sops
            {
              nixpkgs.overlays = [
                nix-claude-code.overlays.default
              ];

              nixpkgs.config.allowUnfreePredicate =
                pkg:
                builtins.elem (nixpkgs.lib.getName pkg) [
                  "claude"
                ];
            }
          ];
        };

        work-nest-wsl = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs self; };
          modules = [
            ./hosts/work-nest/wsl/configuration.nix
            stylix.nixosModules.stylix
            sops-nix.nixosModules.sops
            {
              nixpkgs.overlays = [
                nix-claude-code.overlays.default
              ];

              nixpkgs.config.allowUnfreePredicate =
                pkg:
                builtins.elem (nixpkgs.lib.getName pkg) [
                  "claude"
                ];
            }
          ];
        };
      };
    };
}
