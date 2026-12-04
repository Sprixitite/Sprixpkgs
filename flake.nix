{

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-vscode-extensions }@inputs :
    let lib = nixpkgs.lib;
        eachSupportedSystem = lib.genAttrs lib.systems.flakeExposed;
    in {
      overlays = eachSupportedSystem (system: {
        default = (import ./overlay.nix {
          pkgs                  = nixpkgs.legacyPackages.${system};
          lib                   = nixpkgs.lib;
          nix-vscode-extensions = nix-vscode-extensions.extensions.${system};
        });
      });
    };

}