# Ghostty is installed as a Homebrew cask (modules/apps.nix); the nixpkgs
# build does not support darwin. package = null makes Home Manager write only
# ~/.config/ghostty/config and the zsh integration.
{...}: {
  programs.ghostty = {
    enable = true;
    package = null;
    enableZshIntegration = true;

    settings = {
      font-family = "JetBrainsMono Nerd Font";
      font-size = 14;
      theme = "dark:Catppuccin Mocha,light:Catppuccin Latte";

      window-save-state = "always";
      macos-titlebar-style = "tabs";
      copy-on-select = "clipboard";
      shell-integration-features = "cursor,sudo,title";

      # Do not set macos-option-as-alt: the Swiss French layout needs Option
      # to type @ # | [ ] { }.

      keybind = [
        # Drop-down terminal from any app.
        "global:cmd+grave_accent=toggle_quick_terminal"
      ];
    };
  };
}
