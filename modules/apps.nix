{pkgs, ...}: {
  # System-wide packages (reproducible, rollback-able).
  # Prefer Home Manager for user packages; keep this list minimal.
  environment.systemPackages = with pkgs; [
    # GNU coreutils, `g`-prefixed (gtimeout, gls, ...) so the macOS BSD
    # versions stay in place. Mainly here for `gtimeout`.
    coreutils-prefixed
    git
  ];

  environment.variables.EDITOR = "nvim";

  # Homebrew must be installed manually first: https://brew.sh
  # GUI apps, App Store apps, and a few CLI tools not in nixpkgs.
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "none";
    };

    # Homebrew-first for fast-moving standalone binaries: nixpkgs follows the
    # 25.11 release branch and only lands new upstream versions at the next
    # release, so tools that ship often sit months behind here.
    #
    # The exception is anything with a Home Manager module (fzf, atuin, zoxide,
    # eza, bat, delta, yazi, neovim, git). Those stay in Nix even when slightly
    # behind — HM generates their config and shell integration, and trading
    # declarative config for a minor version bump is a bad deal.
    brews = [
      "actionlint"
      "arduino-cli"
      "awscli"
      "gh"
      "googleworkspace-cli"
      "imagemagick"
      "mas"
      "node"
      "opentofu"
      "pandoc"
      "pdm"
      "pnpm"
      "poppler"
      "rust"
      "tf-summarize"
      "typst"
      "uv"
      "yt-dlp"
    ];

    casks = [
      "1password"
      "1password-cli"
      "balenaetcher"
      "claude"
      "docker-desktop"
      "drawio"
      "figma"
      "font-jetbrains-mono-nerd-font"
      "scansnap-home"
      "gcloud-cli"
      "ghostty"
      "github"
      "google-drive"
      "herdr-app"
      {
        name = "libreoffice";
        greedy = true;
      }
      {
        name = "microsoft-teams";
        greedy = true;
      }
      "notion"
      "plaud"
      "raycast"
      "sketchup"
      "slack"
      "tailscale-app"
      "vlc"
      "xmind"
      "zed"
      "zen"
    ];

    masApps = {
      "nordvpn" = 905953485;
      "whatsapp" = 310633997;
      "windows app" = 1295203466;
    };
  };
}
