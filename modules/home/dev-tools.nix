{
  lib,
  pkgs,
  config,
  ...
}:
with lib;
let
  cfg = config.programs.phenix.devTools;
in
{
  options.programs.phenix.devTools = {
    enable = mkEnableOption "Phenix curated dev-tools package set";
  };

  config = mkIf cfg.enable {
    home.packages = (import ../../packages/dev-tools.nix { inherit pkgs; }).homePackages;
  };
}
