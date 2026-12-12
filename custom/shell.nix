# Personal shell setup: zsh + local-only Atuin history.
# Custom module (no flag): importing it in machine.nix switches it on.
{ config, pkgs, ... }:
let
  user = config.my.user.name;
in
{
  # System level: zsh must be enabled system-wide to be used as a login shell.
  programs.zsh.enable = true;
  users.users.${user}.shell = pkgs.zsh; # only this account, not every user

  # User level: the shell config itself, managed by Home Manager (~/.zshrc).
  home-manager.users.${user} = {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true; # Atuin hooks into this as its first strategy
      syntaxHighlighting.enable = true;

      initContent = ''
        setopt AUTO_CD

        # Ultra-clean single-line prompt: current folder + status arrow
        PROMPT='%F{cyan}%1~%f %(?.%F{magenta}.%F{red})❯%f '
      '';
    };

    # Local-only shell history search
    programs.atuin = {
      enable = true;
      enableZshIntegration = true;
      flags = [ "--disable-ai" ];
      settings = {
        search_mode = "fuzzy";
        style = "compact";

        ui = {
          columns = [ "command" ];
        };

        # Disable sync & all background network checks
        auto_sync = false;
        update_check = false;

        # Disable AI & coding agent thread capture
        # (newer Atuin features: remove these and the flag above if the
        # packaged version complains about them)
        ai = {
          enabled = false;
        };
        threads = {
          capture = false;
        };
      };
    };
  };
}
