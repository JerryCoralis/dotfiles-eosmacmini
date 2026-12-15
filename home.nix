{ config, pkgs, user, ... }:

let
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
in
{
  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    ripgrep   # fast search
    fd        # fast find
    fzf       # fuzzy finder
    jq        # JSON on the command line
    lazygit
    neovim
    nerd-fonts.hack
  ];
  fonts.fontconfig.enable = true;
  home.sessionVariables.EDITOR = "nvim";

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;      # ghost text from history
    syntaxHighlighting.enable = true;  # valid commands turn green
    initContent = ''
      bindkey '^f' autosuggest-accept
    '';
    shellAliases = {
      ".." = "cd ..";
      add = "git add .";
      push = "git push";
      pull = "git pull";
      m = "git switch main";
    };
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$cmd_duration$line_break$character";
      character = {
        success_symbol = "[❯](purple)";
        error_symbol = "[❯](red)";
      };
      cmd_duration.format = "[$duration]($style) ";
    };
  };

  # Links back to the repo: ~/.config/<app> points at home/.config/<app>
  home.file.".config/wezterm".source = link "home/.config/wezterm";
  home.file.".config/nvim".source = link "home/.config/nvim";
  home.file.".config/herdr".source = link "home/.config/herdr";
  home.file.".claude/settings.json".source = link "home/.claude/settings.json";
  home.file.".claude/CLAUDE.md".source = link "home/AGENTS.md";
  home.file.".codex/AGENTS.md".source = link "home/AGENTS.md";
  home.file.".config/opencode/AGENTS.md".source = link "home/AGENTS.md";
}
