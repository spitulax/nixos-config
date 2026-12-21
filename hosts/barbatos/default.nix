{ inputs
, pkgs
, homeSpecialisations
, ...
}: {
  imports = with inputs; [
    ./hardware-configuration.nix
    nixos-hardware.nixosModules.common-pc-laptop
    nixos-hardware.nixosModules.common-pc-laptop-ssd
    nixos-hardware.nixosModules.common-cpu-intel
    nixos-hardware.nixosModules.common-gpu-intel
  ];

  # Config modules
  configs = {
    desktop = {
      enable = true;
      fonts = {
        cjkFonts = true;
        nerdFonts = true;
        notoFonts = true;
        defaultFonts.sansSerif = [{
          name = "Fira Sans";
          package = pkgs.fira;
        }];
      };
    };

    server = {
      seanime = {
        enable = true;
        openFirewall = true;
      };
    };

    laptop.enable = true;
    openssh.addHostKeys = true;
    gaming.enable = true;
    keymapper.enable = false;
    steam.enable = true;
    tablet.enable = true;
    vm = {
      qemu = false;
      waydroid = false;
    };
    warp.enable = false;
    hardware.intel.enable = true;
    sops.enable = true;
    perf.enable = true;
    docker.enable = false;
    keyd.enable = true;
    sql.enable = false;
    hotspot.enable = true;
    iotDev.enable = true;
  };

  # Hardware
  hardware.enableRedistributableFirmware = true;
  boot.kernelModules = [ "synaptics_usb" ];
  boot.initrd.kernelModules = [ "i915" ];
  services.thermald.enable = true;
  boot.extraModprobeConfig = ''
    options kvm_intel nested=1
    options rfkill master_switch_mode=2
  '';

  # Misc services
  programs.gamemode = {
    settings = {
      general = {
        igpu_desiredgov = "performance";
        igpu_power_threshold = -1;
      };
    };
  };

  # Specialisations
  specialisation = {
    # Different specialisations to avoid possibilities of conflict
    # sway.configuration = {
    #   configs = {
    #     desktop = {
    #       displayManager = false;
    #       environments.sway = true;
    #     };
    #     powerManager = {
    #       enable = true;
    #       program = "auto-cpufreq";
    #     };
    #   };
    #   home-manager.users.bintang = homeSpecialisations."bintang@barbatos".sway;
    # };
    plasma6.configuration = {
      configs.desktop.environments.plasma6 = true;
      home-manager.users.bintang = homeSpecialisations."bintang@barbatos".plasma6;
    };
  };
}
