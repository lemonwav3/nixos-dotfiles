{ config, lib, pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
    # Code editors
    vim 
    neovim 

    # File explorers
    kdePackages.dolphin

    # Music players
    rmpc
    
    # Browsers
    librewolf

    # System utils 
    btop # system monitor
    dysk # storage monitor
    git
    grim # Screenshots?
    slurp # Screenshots
    wl-clipboard
    fastfetch
    zapzap
    localsend
    ytdownloader
    wget
    qbittorrent
    unzip
    kdePackages.kio-extras
    kdePackages.ark
    lazygit
    udisks2
    
    (python3.withPackages (ps: with ps; [
      dbus-python
  # add other python libs your script needs, e.g. pygobject3
    ]))

    # System-wide cursor theme for the Wayland SDDM greeter (Weston only draws
    # a pointer if the theme exists in its XCURSOR_PATH).
    bibata-cursors
  ];

  programs.firefox.enable = true;
  services.udisks2.enable=true;
  hardware.opentabletdriver.enable = true;
}
