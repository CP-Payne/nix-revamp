# VS Code with AI features, telemetry and automatic updates switched off.
# Home Manager manages settings.json (read-only): change settings here.
{ config, lib, pkgs, ... }:
let
  cfg  = config.my.apps.vscode;
  user = config.my.user.name;
in
{
  options.my.apps.vscode.enable = lib.mkEnableOption "VS Code (AI and telemetry disabled)";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.programs.vscode = {
      enable = true;
      package = pkgs.vscode;

      profiles.default.userSettings = {
        # AI features off
        "chat.disableAIFeatures" = true;
        "chat.commandCenter.enabled" = false;
        "chat.agent.enabled" = false;
        "chat.mcp.discovery.enabled" = false;
        "github.copilot.enable" = { "*" = false; };
        "inlineChat.enableV2" = false;

        # Telemetry and experiments off
        "telemetry.telemetryLevel" = "off";
        "telemetry.feedback.enabled" = false;
        "workbench.enableExperiments" = false;
        "workbench.settings.enableNaturalLanguageSearch" = false;

        # Updates and online lookups off (Nix handles updates)
        "update.mode" = "none";
        "update.showReleaseNotes" = false;
        "extensions.autoUpdate" = false;
        "extensions.autoCheckUpdates" = false;
        "extensions.ignoreRecommendations" = true;
        "npm.fetchOnlinePackageInfo" = false;
      };
    };
  };
}
