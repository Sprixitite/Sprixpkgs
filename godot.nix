{ pkgs, lib, ... }@inputs: 
let desktopItem = pkgs.makeDesktopItem {
      name = "org.godotengine.Editor";
      type = "Application";

      desktopName = "Godot Editor";
      genericName = "Libre game engine";
      noDisplay   = true;
      comment     = "Multi-platform 2D and 3D game engine with a feature-rich editor";
      icon = "godot";

      terminal = false;

      mimeTypes = [ "application/x-godot-project" ];
      categories = [ "Development" "IDE" ];
      
      startupWMClass = "org.godotengine.Editor";
    };
    sharedAttrs = oa: {
      postInstall = (oa.postInstall or "") + ''
        cp -r ${desktopItem}/share/applications $out/share
      '';

      withPrecision = "double";
      withX11 = false;
    };
    godotPkgs = pkgs.godotPackages_4_7;
in rec {
  std = godotPkgs.godot.overrideAttrs sharedAttrs;
  mono = (godotPkgs.godot-mono.overrideAttrs sharedAttrs).overrideAttrs(oa: {
    dotnet-sdk = pkgs.dotnetCorePackages.sdk_10_0-source;
  });
}