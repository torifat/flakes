{
  lib,
  appimageTools,
  makeDesktopItem,
  makeWrapper,
  mySource,
}:
let
  desktopItem = makeDesktopItem {
    name = "scalpel";
    desktopName = "Scalpel";
    exec = "scalpel";
    categories = [ "Game" "Utility" ];
    startupWMClass = "Scalpel";
  };
in
appimageTools.wrapType2 {
  inherit (mySource) pname version src;

  nativeBuildInputs = [ makeWrapper ];
  extraInstallCommands = ''
    wrapProgram "$out/bin/scalpel" --add-flags "--ozone-platform=x11"
    mkdir -p "$out/share/applications"
    cp ${desktopItem}/share/applications/scalpel.desktop "$out/share/applications/"
  '';

  meta = {
    description = "Path of Exile 1 and 2 overlay and price checker";
    homepage = "https://github.com/scalpelpoe/scalpel";
    mainProgram = "scalpel";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
