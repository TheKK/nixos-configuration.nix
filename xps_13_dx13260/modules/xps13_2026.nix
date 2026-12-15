{ config, lib, pkgs, ... }:

{
  # WORKAROUND FOR NOW, can be removed after default kernel works.
  #
  # We need kernel >= 7.1 to identity sound device correctly for 
  # loading correct DSP firmware
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.loader.grub = {
    configurationLimit = 10; 
  };

  # WORKAROUND FOR NOW, can be removed after new release of alsa-ucm-conf
  #
  # Fix configure issue in alsa-ucm-conf
  environment.variables = {
    ALSA_CONFIG_UCM2 = "${pkgs.nixpkgs-unstable.alsa-ucm-conf}/share/alsa/ucm2";
  };

  # For zsh completions.
  environment.pathsToLink = [ "/share/zsh" ];
  
#   boot.extraModprobeConfig = ''
#     options snd_soc_sof_sdw quirk=65536
#   '';
# 
  hardware.intelgpu = {
    driver = "xe";
    vaapiDriver = "intel-media-driver";
  };

  hardware = {
    enableRedistributableFirmware = true;
    sensor.iio.enable = true;

    bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-rime
        fcitx5-mozc
      ];
    };
  };

  services = {
    # Audio
    pipewire = {
      enable = true;
      audio.enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    fwupd.enable = true;
    thermald.enable = true;
    intel-lpmd.enable = true;
    upower.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # Sound
    alsa-utils
    pulseaudio
    wiremix
    pipewire
    nixpkgs-unstable.alsa-firmware
    nixpkgs-unstable.alsa-ucm-conf
    nixpkgs-unstable.sof-firmware
  ];
}

