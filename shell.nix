let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-26.05";
  pkgs = import nixpkgs {
    config = { };
    overlays = [ ];
  };
in

pkgs.mkShell {
  packages = with pkgs; [
    # build-essential equivalents?
    stdenv
    python3

    cmake
    ncurses5
    # Wayland support
    wayland-scanner
    wayland-protocols
    # X11 support
    libX11
    libXrandr
    libXinerama
    libXcursor
    libXi

    # OpenGL
    libGL

    # technically optional, for video support
    ffmpeg
  ];
}
