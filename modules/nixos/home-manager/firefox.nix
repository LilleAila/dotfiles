{ lib, ... }:
{
  flake.modules.nixos.firefox =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    {
      config = lib.mkMerge [
        (lib.mkIf config.hm.settings.browser.firefox.enable {
          programs.firefox = {
            enable = true;
            # TODO: install extensions and configure stuff here
            # nativeMessagingHosts.tridactyl = true;
          };
        })
        {
          nixpkgs.config.permittedInsecurePackages = [
            "firefox-esr-140-bin-unwrapped-140.17.0esr"
          ];
        }
      ];
    };
}
