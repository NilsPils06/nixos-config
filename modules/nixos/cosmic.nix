{ ... }:
{
  flake.modules.nixos.cosmic =
    { pkgs, ... }:
    {
      services.desktopManager.cosmic.enable = true;
      services.displayManager.cosmic-greeter.enable = true;

      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };

      environment.systemPackages = with pkgs; [
        file-roller
        imv
        mpv
      ];

      environment.sessionVariables.NIXOS_OZONE_WL = "1";
    };
}
