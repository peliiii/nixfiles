{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [ super-productivity ];

  persist.users.david.directories = [
    ".config/superProductivity"
  ];
}
