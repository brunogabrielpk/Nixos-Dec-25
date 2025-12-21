{ config, pkgs, pkgs-unstable, compose2nix, ...} :

{
  home.username = "pokkew";
  home.homeDirectory = "/home/pokkew";

  home.packages = [
    # Standard packages (come from stalbe 25.05)
    pkgs.ripgrep
    pkgs.bat
    pkgs.flatpak
    pkgs.nerd-fonts.monofur
    pkgs.nerd-fonts.go-mono
    pkgs.nerd-fonts.mononoki
    pkgs.nerd-fonts.hack
    pkgs.telegram-desktop
    pkgs.bitwarden-desktop
    pkgs.libreoffice
    pkgs.docker
    pkgs.unzip
    pkgs.docker-compose
    pkgs.dbeaver-bin
    pkgs.anydesk
    pkgs.xrdp
    pkgs.unixtools.netstat


    # Unstable packages (trying to get zed from unstable)
    pkgs-unstable.zed-editor
    pkgs-unstable.emacs
    pkgs-unstable.gemini-cli
    pkgs-unstable.antigravity
    # pkgs-unstable.prusa-slicer
    # pkgs-unstable.super-slicer-beta
    pkgs-unstable.orca-slicer

    # Orca-slice with wayland fix
    #(pkgs-unstable.orca-slicer.overrideAttrs (old: {
    #  nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkgs.makeWrapper ];

    # postInstall = (old.postInstall or "") + ''
    #    wrapProgram $out/bin/orca-slicer \
    #	--set MESA_LOADER_DRIVER_OVERRIDE zink \
    #	--set GALLIUM_DRIVER zink \
    #    --set __EGL_VENDOR_LIBRARY_FILENAMES ${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json \
    #	--set GDK_BACKEND x11 \
    #    --set WEBKIT_DISABLE_COMPOSITING_MODE 1
    #  '';
    #}))
  ];

  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
