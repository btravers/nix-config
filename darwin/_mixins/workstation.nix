{ inputs, pkgs, username, ... }:
{
  # Daily-driver Macs (air, pro): desktop apps and settings, AI agents, brain.
  # Imported from darwin/<hostname>/default.nix; the runner leaves it out.
  imports = [ ./desktop ];

  home-manager.users.${username}.imports = [ ../../home-manager/workstation.nix ];

  environment.systemPackages = [ pkgs.spotify ];

  nix-homebrew.taps."nikitabobko/homebrew-tap" = inputs.homebrew-aerospace;
  nix-homebrew.taps."ddalcu/homebrew-mlx-serve" = inputs.homebrew-mlx-serve;
  nix-homebrew.taps."jundot/homebrew-omlx" = inputs.homebrew-omlx;

  homebrew = {
    brews = [
      "gdb"
      "lsusb"
      "minicom"
      # Without native kernels: --with-custom-kernel needs full Xcode.
      "jundot/omlx/omlx"
      "opencode"
      "sdl2"
    ];
    casks = [
      "autodesk-fusion"
      "bambu-connect"
      "bambu-studio"
      "chatgpt"
      "claude"
      "cyberghost-vpn"
      "firefox@developer-edition"
      "font-jetbrains-mono-nerd-font"
      "ghostty"
      "google-chrome"
      "intellij-idea"
      "lm-studio"
      "ddalcu/mlx-serve/mlx-serve"
      "obsidian"
      "nikitabobko/tap/aerospace"
      "raycast"
      "secretive"
      "slack"
      "vorssaint"
      "whatsapp"
      "zed"
    ];
  };
}
