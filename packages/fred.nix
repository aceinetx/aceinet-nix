{ lib, pkgs, ... }:
pkgs.stdenv.mkDerivation rec {
  name = "fred";
  executableName = "fred-linux";

  src = pkgs.requireFile {
    message = ''
      fred is currently in alpha, you need to manually add the executable: nix-store --add-fixed sha1 ${executableName}
    '';
    name = executableName;
    sha1 = "73a48c5ebbde4889d5e9f3b5d47204c53376d035";
  };

  nativeBuildInputs = with pkgs; [
    tree
    makeWrapper
  ];

  unpackPhase = ''
    runHook preUnpack

    mkdir -p source
    cp $src source/fred-linux
    chmod +x source/fred-linux
    cd source

    runHook postUnpack
  '';

  desktopItem = pkgs.makeDesktopItem {
    name = "fred";
    desktopName = "Fred";
    comment = "A cool editor";
    exec = "fred";
    terminal = false;
    type = "Application";
    categories = [
      "Development"
    ];
  };

  libPath = pkgs.lib.makeLibraryPath (
    with pkgs;
    [
      libGL
      libx11
      libxext
      libxrandr
      libatomic_ops
    ]
  );

  buildPhase = ''
    mkdir -p $out/bin
    cp fred-linux $out/bin/fred-real

    makeWrapper $out/bin/fred-real $out/bin/fred --set LD_LIBRARY_PATH "${libPath}"

    mkdir -p "$out/share/applications"
    cp "${desktopItem}/share/applications/fred.desktop" "$out/share/applications"
  '';
}
