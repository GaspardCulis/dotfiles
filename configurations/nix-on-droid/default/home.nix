{flake, ...}: let
  inherit (flake.inputs) self;
in {
  imports = [
    (self + /configurations/home/gaspard)
  ];

  gasdev = {
    shell.helix.wakatime = true;
  };

  # Read the changelog before changing this value
  home.stateVersion = "24.05";
}
