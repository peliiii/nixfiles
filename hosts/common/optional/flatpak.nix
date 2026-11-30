{
  services.flatpak.enable = true;

  persist = {
    directories = [
      "var/lib/flatpak"
    ];

    users.david.directories = [
      ".local/share/flatpak"
      ".var/app"
    ];
  };
}
