{ pkgs, ... }:
let
  names = [
    "git"
    "gh"
    "ripgrep"
    "fd"
    "fzf"
    "bat"
    "eza"
    "delta"
    "jq"
    "htop"
    "btop"
    "tmux"
    "lazygit"
    "zoxide"
    "curl"
    "wget"
    "unzip"
    "starship"
  ];
  packages = pkgs.lib.genAttrs names (name: pkgs.${name});
in
{
  inherit packages;
  homePackages = map (name: packages.${name}) names;
}
