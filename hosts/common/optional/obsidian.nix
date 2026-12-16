{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [ obsidian ];

  persist.users.david.directories = [
    ".config/obsidian"
    #"Documents/obsidian"
  ];
}
