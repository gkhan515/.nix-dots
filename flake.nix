{
  description = "my config flake";

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    darwin = {
      url = "github:LnL7/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # nixCats.url = "github:BirdeeHub/nixCats-nvim";
    # nixvim.url = "github:nix-community/nixvim";
    stylix.url = "github:danth/stylix";
  };

  outputs = {self, nixpkgs, home-manager, ...}@inputs:
  {
    nixosConfigurations = {
      default = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./machines/x86_64-linux/configuration.nix
          home-manager.nixosModules.default
          inputs.stylix.nixosModules.stylix
        ];
      };

    };

    homeConfigurations =
      let
        p = nixpkgs.legacyPackages;
      in {
      default = home-manager.lib.homeManagerConfiguration {
        extraSpecialArgs = { inherit inputs; };
        pkgs = p."x86_64-linux";
        modules = [ ./machines/x86_64-linux/home.nix ];
      };
      darwin = home-manager.lib.homeManagerConfiguration {
        extraSpecialArgs = { inherit inputs; };
        pkgs = p."aarch64-darwin";
        modules = [ ./machines/macos/home.nix ];
      };
    };

    darwinConfigurations = {
      default = inputs.darwin.lib.darwinSystem {
        specialArgs = { inherit self; inherit inputs; };
        modules = [ 
          ./machines/macos/configuration.nix
          # home-manager.darwinModules.home-manager
        ];
      };
    };

  };
}
