{
  inputs,
  pkgs,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;
  agents = inputs.llm-agents.packages.${system};
  unstable = inputs.nixpkgs-unstable.legacyPackages.${system};
  zenBrowser = inputs.zen-browser.packages.${system}.default;

  tern = pkgs.callPackage ../../pkgs/tern.nix { };
  learnharness = pkgs.callPackage ../../pkgs/learnharness.nix { };
  openmausbot = pkgs.callPackage ../../pkgs/openmausbot.nix { };

in
{
  home.packages =
    (with pkgs; [
      # Desktop applications
      adw-gtk3
      blender
      chromium
      darkman
      file-roller
      unar
      fuzzel
      godot
      gpu-screen-recorder-gtk
      kitty
      libnotify
      libreoffice
      imv
      (thunar.override { thunarPlugins = [ thunar-archive-plugin ]; })
      networkmanagerapplet
      obsidian
      obs-studio
      onlyoffice-desktopeditors
      papers
      prismlauncher
      pavucontrol
      quickshell
      satty
      solaar

      # Wayland and media integration
      brightnessctl
      cliphist
      ddcutil
      ffmpeg
      playerctl
      wl-clipboard
      xdg-terminal-exec
      wlsunset

      # CLI and development tools
      age
      bat
      btop
      bubblewrap
      eza
      fd
      fzf
      helix
      jq
      lazydocker
      lazygit
      nixd
      nixfmt
      podman-compose
      psmisc
      python3
      ripgrep
      sops
      typst
      (python3Packages.toPythonApplication python3Packages.trafilatura)
      unzip
      uv
      wget
      yazi
      zip
      zoxide
    ])
    ++ [
      zenBrowser
    ]
    ++ (with agents; [
      antigravity-cli
      antigravity-hub
      chatgpt
      claude-code
      claude-desktop
      grok
      omp
      pi
      prime-agent
      ccusage
      herdr
      codex
    ])
    ++ [
      learnharness
      openmausbot
      tern
      unstable.zed-editor
    ];

  # OpenMausBot writes its own login entry, pointing at the unwrapped
  # -extracted binary from inside its FHS sandbox, which can't run outside the
  # wrapper. Own the file and hide it, so the app can't re-enable autostart.
  xdg.configFile."autostart/openmausbot.desktop" = {
    force = true;
    text = ''
      [Desktop Entry]
      Type=Application
      Name=OpenMausBot
      Hidden=true
    '';
  };
}
