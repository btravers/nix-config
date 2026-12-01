{ config, ... }:
{
  # The mlx-serve cask (darwin/_mixins/workstation.nix) ships its CLI inside the
  # app bundle without linking it; ~/.local/bin is on PATH (terminal/zsh.nix).
  home.file.".local/bin/mlx-serve".source =
    config.lib.file.mkOutOfStoreSymlink "/Applications/MLX-Serve.app/Contents/MacOS/mlx-serve";
}
