{ pkgs, primaryUser, ... }:
{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # optional `docker` alias
    defaultNetwork.settings.dns_enabled = true; # needed for podman-compose DNS
    #dockerSocket = true;
    # autoPrune = {
    #   enable = true;
    #   flags = [ "--all" ];
    # };
  };

  users.users.${primaryUser} = {
    autoSubUidGidRange = true; # writes /etc/subuid + /etc/subgid for you
  };

  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}
