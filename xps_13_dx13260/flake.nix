{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/aeb1a4906f70d8512a222535a540275b360bf113";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    nixos-hardware.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs = inputs@{ self, nixpkgs, nixpkgs-unstable, nixos-hardware, home-manager, ... }: {
    legacyPackages.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux;
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [ 
        {
          nixpkgs.overlays = [
            (final: prev: {
               nixpkgs-unstable = nixpkgs-unstable.legacyPackages.${final.stdenv.hostPlatform.system};
            })
          ];
	}
        ./configuration.nix 
        nixos-hardware.nixosModules.common-pc-laptop
        nixos-hardware.nixosModules.common-pc-laptop-ssd
        nixos-hardware.nixosModules.common-cpu-intel
        ./modules/hyprland.nix
        ./modules/xps13_2026.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { };
          home-manager.users.kk = ./home/kk;
        }
      ];
    };
  };
}

