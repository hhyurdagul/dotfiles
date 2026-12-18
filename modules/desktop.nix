{ lib, pkgs, ... }:

{
  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  hardware.i2c.enable = true;
  programs = {
    dconf.enable = true;
    steam.enable = true;
    gamemode.enable = true;
    hyprlock.enable = true;
    localsend = {
      enable = true;
      openFirewall = true;
    };
  };

  hardware.steam-hardware.enable = true;

  services = {
    gvfs.enable = true;
    # programs.hyprlock forces this on; its unit carries nixpkgs' Hyprland on
    # PATH and is shadowed by the Home Manager hypridle service anyway.
    hypridle.enable = lib.mkForce false;
    tumbler.enable = true;
    udisks2.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
    gnome.gnome-keyring.enable = true;

    logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "suspend";
      HandleLidSwitchDocked = "ignore";
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };

  xdg.portal.enable = true;

  # Kooha can't take niri's DMA-BUF screencasts. GPU Screen Recorder can, and
  # its setcap gsr-kms-server wrapper also records a monitor without the
  # portal's picker. Encodes through VA-API on the iGPU.
  programs.gpu-screen-recorder.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
    font-awesome
    corefonts
  ];
}
