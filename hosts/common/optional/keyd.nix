{
  services.keyd = {
    enable = true;

    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          leftshift = "oneshot(shift)";
          rightcontrol = "meta";
        };
      };
    };
  };
}
