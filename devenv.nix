{pkgs, ...}: {
  # rust 🦀
  # enable rust via devenv if you would like (assuming u have nix lol) !!
  # commenting in favor of system installed rust
  #
  /*
     languages.rust = {
    enable = true;
    channel = "nightly";
  };
  */

  # go 🦫
  # enable go via devenv if you would like (assuming u have nix lol) !!
  # commenting in favor of system installed go
  #
  # languages.go.enable = true;

  # git hooks
  git-hooks.hooks = {
    # nix
    alejandra.enable = true;

    # go
    gofmt.enable = true;
    golangci-lint.enable = true;
    gotest.enable = true;

    # rust
    rustfmt.enable = true;
    clippy = {
      enable = true;
      settings.denyWarnings = true;
    };
  };
}
