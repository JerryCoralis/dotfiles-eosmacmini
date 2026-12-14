{ user, ... }:

{
  nix.enable = false;                     # Determinate already manages Nix
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.primaryUser = user;
  users.users.${user}.home = "/Users/${user}";
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      KeyRepeat = 2;                             # faster key repeats
      InitialKeyRepeat = 15;                     # short delay before repeating starts
      _HIHideMenuBar = true;                     # auto hide menubar
      "com.apple.swipescrolldirection" = false;  # natural scrolling off
      AppleShowAllExtensions = true;
    };

    ".GlobalPreferences"."com.apple.mouse.scaling" = 1.1;  # mouse tracking speed

    CustomUserPreferences.NSGlobalDomain = {
      "com.apple.mouse.linear" = true;           # pointer acceleration off
      "com.apple.scrollwheel.scaling" = 0.6;     # scroll speed
    };

    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";        # list view for Finder by default
    finder.CreateDesktop = false;                # clean desktop
    trackpad.Clicking = true;                    # tap to click
  };

  nix-homebrew = {
    enable = true;
    inherit user;
  };

  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";   # remove anything not listed here
    onActivation.autoUpdate = true;
    brews = [
      # command-line tools from Homebrew go here
    ];
    casks = [
      "wezterm"
    ];
  };
}
