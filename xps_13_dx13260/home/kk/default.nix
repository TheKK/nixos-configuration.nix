{ pkgs, ... }: 
{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    ripgrep
    wl-clipboard
  ];

  home.shell = {
    enableZshIntegration = true;
  };

  programs = {
    zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      historySubstringSearch.enable = true;
    };
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };
    git = {
      enable = true;
      settings = {
        user.name = "Ying-Ruei Liang (TheKK)";
        user.email = "thumbd03803@gmail.com";
      };
      signing = {
        key = "97D5962071B77357B4E4C45DB37E75CC529BF418";
        signByDefault = true;
      };
    };
    gpg = {
      enable = true;
    };
    password-store = {
      enable = true;
      package = pkgs.pass-wayland.withExtensions (exts: [ exts.pass-otp ]);
      settings = {
        PASSWORD_STORE_DIR = "$HOME/.password-store";
      };
    };
  };

  services = {
    gpg-agent = {
      enable = true;
      defaultCacheTtl = 150;
      pinentry.package = pkgs.pinentry-qt;
    };
  };

  wayland.windowManager = {
    niri = {
      enable = true;
    };
  };
}
