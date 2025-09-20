{ config, pkgs, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "nvim";
    rofi = "rofi";
    qtile = "qtile";
    alacritty = "alacritty";
    picom = "picom";
  };
in
{
  imports = 
    [
      ./modules/neovim.nix
      ./modules/suckless.nix
    ];

  home.username = "lain";
  home.homeDirectory = "/home/lain";
  programs.git.enable = true;
  home.stateVersion = "25.05";
  programs.bash = {
    enable = true;
    initExtra = ''
      			export PS1="\[\e[38;5;75m\]\u@\h \[\e[38;5;113m\]\w \[\e[38;5;189m\]\$ \[\e[0m\]"
      		'';
  };
  xdg.configFile = builtins.mapAttrs
    (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
    })
    configs;

  home.packages = with pkgs; [
    ripgrep
    picom
    nil
    nixpkgs-fmt
    nodejs
    gcc
    rofi
    unzip
    xclip
    cmake
    ninja
    vscode
    openjdk
    acpi
    gradle
    neofetch
    xwallpaper
  ];
}
