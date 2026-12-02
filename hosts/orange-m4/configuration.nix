{ config, ... }:
let
  user = config.features.primaryUser;
  home = config.users.users.${user}.home;
in
{
  networking.hostName = "orange-m4";

  nixpkgs.hostPlatform = "aarch64-darwin";

  features = {
    podman.enable = true;
    tailscale.enable = true;
    services.dbx-web.enable = true;
  };

  # Each file is complete and encrypted; edit it with `agenix -e`.
  age.secrets = {
    vpn = {
      file = ../../secrets/vpn.age;
      path = "${home}/.local/bin/vpn";
      owner = user;
      mode = "0500";
    };
    # git reads ~/.gitconfig after the Home Manager config in ~/.config/git/config.
    gitconfig = {
      file = ../../secrets/gitconfig.age;
      path = "${home}/.gitconfig";
      owner = user;
    };
    ca = {
      file = ../../secrets/ca.age;
      owner = user;
    };
  };

  system.stateVersion = 7;
}
