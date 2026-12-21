{
  boot.tmp.cleanOnBoot = true;

  preservation.enable = true;
  preservation.preserveAt."/persist" = {
    commonMountOptions = [
      "x-gvfs-hide"
      "x-gvfs-trash"
    ];

    directories = [
      "/var/log"
      "/var/lib/bluetooth"
      "/var/lib/fprint"
      "/var/lib/nixos"
      "/var/lib/sbctl"
      "/var/lib/systemd/coredump"
      "/var/lib/systemd/timers"
      "/etc/NetworkManager/system-connections"
      { directory = "/tmp"; mode = "1777"; }
    ];

    files = [
      { file = "/etc/machine-id"; inInitrd = true; how = "symlink"; }
    ];

    users.david = {
      directories = [
        ".config/dotfiles"
        "Desktop"
        "Documents"
        "Downloads"
        "Music"
        "Pictures"
        "Projects"
        "Videos"
        { directory = ".ssh"; mode = "0700"; }
      ];

      files = [ ];
    };
  };
}
