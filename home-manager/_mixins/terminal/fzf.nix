{ ... }:
{
  programs.fzf = {
    enable = true;
    # Atuin owns Ctrl-R.
    historyWidget.command = "";
  };
}
