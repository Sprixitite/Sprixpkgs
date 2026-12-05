{ pkgs, lib, nix-vscode-extensions }@inputs : final : prev : 
let godotPackages = import ./godot.nix inputs;
in {
  vscode-extensions = nix-vscode-extensions;
  dotnet-sdk        = pkgs.dotnetCorePackages.sdk_10_0;
  godot             = godotPackages.std;
  godot-mono        = godotPackages.mono;
  blender-rocm      = pkgs.symlinkJoin {
    name = "blender-rocm";
    paths = [ pkgs.pkgsRocm.blender ];

    nativeBuildInputs = [ pkgs.makeWrapper ];

    postBuild = ''
      wrapProgram $out/bin/blender --set LD_PRELOAD "${pkgs.rocmPackages.rocm-comgr}/lib/libamd_comgr.so.3"
    '';
  };
}