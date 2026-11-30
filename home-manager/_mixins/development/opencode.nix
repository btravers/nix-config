{
  config,
  lib,
  ...
}:
{
  # The binary comes from Homebrew (darwin/_mixins/workstation.nix): nixpkgs
  # stable lags a major version behind.
  xdg.configFile."opencode/opencode.jsonc".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    mcp = lib.mapAttrs (_: s: {
      type = "local";
      command = [ s.command ] ++ s.args;
    }) config.programs.mcp.servers;
  };
}
