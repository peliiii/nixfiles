{ pkgs, ... }: {
  boot = {
    plymouth = {
      enable = true;
      theme = "catppuccin-macchiato";
      themePackages = [
        (pkgs.catppuccin-plymouth.override {
          variant = "macchiato";
        })
      ];
    };

    consoleLogLevel = 3;
    initrd.kernelModules = [ "xe" ];
    kernelParams = [
      "quiet"
      "splash"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];
  };
}
