# Treefmt configuration
# https://github.com/numtide/treefmt-nix
_: {
  projectRootFile = "flake.nix";

  programs = {
    nixfmt = {
      enable = true;
      strict = true;
    };
    statix.enable = true;
    deadnix.enable = true;
    just.enable = true;
  };

  settings = {
    on-unmatched = "warn";
  };
}
