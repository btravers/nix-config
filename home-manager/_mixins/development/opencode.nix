{
  config,
  lib,
  pkgs,
  ...
}:
{
  # The binary comes from Homebrew (darwin/_mixins/workstation.nix): nixpkgs
  # stable lags a major version behind.
  xdg.configFile."opencode/opencode.jsonc".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    # v2 schema: servers live under mcp.servers (the flat v1 form is ignored).
    mcp.servers =
      lib.mapAttrs (_: s: {
        type = "local";
        command = [ s.command ] ++ s.args;
      }) config.programs.mcp.servers
      # opencode only: other agents have their own browser tooling.
      // {
        playwright = {
          type = "local";
          # --isolated: the default profile dir sits under the read-only
          # nix PLAYWRIGHT_BROWSERS_PATH (EACCES on launch).
          command = [
            (lib.getExe pkgs.playwright-mcp)
            "--isolated"
          ];
        };
      };
    # Pinned: unpinned specs auto-update from npm/git at startup.
    plugins = [
      "@tarquinen/opencode-dcp@3.2.1"
      "superpowers@git+https://github.com/obra/superpowers.git#v7.0.2"
    ];
    # Ordered rules; everything not listed keeps opencode's defaults.
    permissions = [
      {
        action = "external_directory";
        resource = "*";
        effect = "ask";
      }
      {
        action = "shell";
        resource = "git push*";
        effect = "ask";
      }
    ];
  };

  xdg.configFile."opencode/AGENTS.md".text = ''
    # Global rules

    - After any change, run the project's tests and build (or the closest
      check it has) and fix failures before saying you are done.
    - For UI work, open the page with the Playwright MCP, take a screenshot,
      and check it matches the request before saying you are done.
    - Never claim something works without showing the command or screenshot
      that proves it.
  '';

  # `mlx-serve launch opencode` sets XDG_CONFIG_HOME=~/.mlx-serve/opencode2, so
  # that session never reads ~/.config/opencode. Its own cli.json is left alone.
  home.file.".mlx-serve/opencode2/opencode/opencode.jsonc".source =
    config.xdg.configFile."opencode/opencode.jsonc".source;
  home.file.".mlx-serve/opencode2/opencode/AGENTS.md".source =
    config.xdg.configFile."opencode/AGENTS.md".source;
}
