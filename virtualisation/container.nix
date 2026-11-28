{ pkgs, ... }:
{
  virtualisation.containers = {
    shortnames.enable = true;

    registries.settings = {
      unqualified-search-registries = [ ];
      short-name-mode = "enforcing";
    };
  };

  environment.systemPackages = with pkgs; [
    crane
  ];

}
