{
  description = "Joshua's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    caelestia-shell = {
      url = "github:Joshua154/caelestia-shell/own/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
    settings = import ./settings.nix;
    inherit (settings) system;

    # Both hosts, Home Manager and the on-demand tools share a package set.
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };

    mkHost = hostname: let
      args = {
        inherit inputs settings hostname;
        host = nixpkgs.lib.recursiveUpdate settings.defaults settings.hosts.${hostname};
        username = settings.user.name;
      };
    in
      nixpkgs.lib.nixosSystem {
        specialArgs = args;
        modules = [
          {nixpkgs.pkgs = pkgs;}
          ./hosts/${hostname}
          ./modules

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = args;
              users.${args.username}.imports = [./home];
            };
          }
        ];
      };
  in {
    formatter.${system} = pkgs.alejandra;

    devShells.${system} = import ./environments.nix {inherit pkgs;};

    nixosConfigurations = nixpkgs.lib.genAttrs (builtins.attrNames settings.hosts) mkHost;

    checks.${system} = builtins.mapAttrs (_: host: host.config.system.build.toplevel) self.nixosConfigurations;
  };
}
