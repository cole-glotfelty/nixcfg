{ ... }:

{
  # Host-specific overrides for alpha-1-5 - template imports are handled automatically
  features.cli.latex.enable = false;

  # Installed via environment.systemPackages on alpha-1-5 so nix-darwin puts
  # real .app bundles in /Applications/Nix Apps (indexed by Spotlight).
  # alacritty accepts null here; mpv's HM option requires a package derivation.
  programs.alacritty.package = null;
}
