#~/.dotfiles/modules/plasma.nix
{ config, lib, pkgs, ... }:
{
  services = {
    xserver.enable = true;
    displayManager = {
      sddm.enable = true;
      sddm.wayland.enable = false;
      defaultSession = "plasma";
      # defaultSession = "plasmawayland"
      autoLogin = {
        enable = false;
        user = "wings";
      };
    };
    desktopManager.plasma6.enable = true;
  };
}
