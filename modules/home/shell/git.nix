{ self, lib, ... }:
{
  flake.modules.homeManager.git =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    {
      config = lib.mkIf config.settings.terminal.utils.enable {
        programs.git = {
          enable = true;
          settings = {
            user = {
              name = "LilleAila";
              email = "olai.solsvik@gmail.com";
            };

            alias = {
              p = "push";
              pu = "pull";
              pr = "pull --rebase";
              pp = "!git pull --rebase && git push";
              co = "checkout";
              cm = "commit";
              c = "commit -m";
              a = "add";
              aa = "add -A";
              wc = "whatchanged";
              d = "diff";
              fu = "fetch upstream";
              fu-shallow = "fetch --depth=1 upstream";
              cl = "clone";
              cl-shallow = "clone --depth=1";
            };

            init.defaultBranch = "main";
            commit.gpgSign = true;
            gpg.program = "${lib.getExe config.programs.gpg.package}";
            user.signingKey = self.keys.gpg.id;
          };

          ignores = [
            ".direnv"
            "result"
            ".aider"
          ];
        };

        home.packages = [ pkgs.git-crypt ];

        programs.lazygit = {
          enable = true;
          settings = {
            gui.theme =
              let
                c = self.colorScheme.palette;
              in
              {
                activeBorderColor = [
                  "#${c.base07}"
                  "bold"
                ];
                inactiveBorderColor = [ "#${c.base04}" ];
                searchingActiveBorderColor = [
                  "#${c.base02}"
                  "bold"
                ];
                optionsTextColor = [ "#${c.base06}" ];
                selectedLineBgColor = [ "#${c.base03}" ];
                cherryPickedCommitBgColor = [ "#${c.base02}" ];
                cherryPickedCommitFgColor = [ "#${c.base03}" ];
                unstagedChangesColor = [ "#${c.base08}" ];
                defaultFgColor = [ "#${c.base05}" ];
              };
          };
        };

        programs.gpg = {
          enable = true;
          homedir = "${config.home.homeDirectory}/.gnupg";
          mutableKeys = true; # FIXME ? it might be better to keep mutable, idk
          publicKeys = [
            # Remember to run `gpg2 --card-status` so that secret keys work
            {
              text = self.keys.gpg.public;
              trust = "ultimate";
            }
            {
              text = self.keys.gpg.other.ildenh;
              trust = "ultimate";
            }
          ];
        };

        # settings.persist.home.cache_files = [ "gpg-key.asc" ]; # Maybe FIXME
        settings.persist.home.cache = [
          ".gnupg"
          ".local/state/lazygit"
        ];
      };
    };
}
