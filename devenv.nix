{
  pkgs,
  # lib,
  # config,
  # inputs,
  ...
}:

{
  languages = {
    python = {
      enable = true;
    };
    nix = {
      enable = true;
    };
  };

  git-hooks.hooks = {
    typos.enable = true;
    deadnix.enable = true;
    statix.enable = true;
  };

  packages = with pkgs; [
    nixfmt
    typos-lsp
    tailwindcss-language-server
  ];
  # See full reference at https://devenv.sh/reference/options/
}
