{ lib, ... }:
{
  flake.modules.homeManager.zsh =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    let
      inherit (lib) mkOption types;
    in
    {
      options.settings.terminal = {
        zsh.enable = lib.mkEnableOption "zsh";
        zsh.theme = mkOption {
          type = types.str;
          default = "nanotech";
        };
      };

      config = lib.mkIf config.settings.terminal.zsh.enable {
        settings.persist.home.cache_files = [ ".zsh_history" ];
        programs.zsh = {
          enable = true;
          enableCompletion = true;
          autosuggestion.enable = true;
          syntaxHighlighting.enable = true;
          oh-my-zsh = {
            enable = true;
            # https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
            inherit (config.settings.terminal.zsh) theme;
          };
          initContent = ''
            unsetopt HIST_SAVE_BY_COPY

            ex = () {
              if [ -f $1 ] ; then
                case $1 in
                  *.tar.bz2) tar xjf $1 ;;
                  *.tar.gz)  tar xzf $1 ;;
                  *.bz2)     bunzip2 $1 ;;
                  *.rar)     ${pkgs.unrar-wrapper}/bin/unrar x $1 ;;
                  *.gz)      gunzip $1 ;;
                  *.tar)     tar xf $1 ;;
                  *.tbz2)    tar xjf $1 ;;
                  *.tgz)     tar xzf $1 ;;
                  *.zip)     ${pkgs.unzip}/bin/unzip $1 ;;
                  *.Z)       uncompress $1 ;;
                  *.7z)      ${pkgs.p7zip}/bin/7z x $1 ;;
                  *.deb)     ar x $1 ;;
                  *.tar.xz)  tar xf $1 ;;
                  *.tar.zst) unzstd $1 ;;
                  *)         echo "Could not extract $1"
                esac
              else
                echo "$1 is not a valid file"
              fi
            }

            run() {
              NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix run nixpkgs#$1 --impure -- ''${@:2}
            }

            Run() {
              NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix shell nixpkgs#$1 --impure -c ''${@:2}
            }

            git() {
              if [ "$#" -eq 0 ]; then
                lazygit
              else
                command git "$@"
              fi
            }

            # very janky function that runs and detaches a process, while respecting aliases
            detach() {
              if [ "$#" -eq 0 ]; then
                echo "Usage: detach <command> [args...]" >&2
                return 1
              fi

              local cmd_name="$1"
              shift

              if [[ -n "''${aliases[$cmd_name]}" ]]; then
                eval "nohup ''${aliases[$cmd_name]} ''${(q)@} < /dev/null > /dev/null 2>&1 &"
              else
                nohup "$cmd_name" "$@" < /dev/null > /dev/null 2>&1 &
              fi
              disown 2>/dev/null || true
            }
          '';
        };
      };
    };
}
