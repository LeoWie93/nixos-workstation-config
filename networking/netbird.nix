{
  primaryUser,
  ...
}:
{
  services.netbird = {
    ui.enable = true;
    clients.default = {
      port = 51820;
      name = "netbird";
      interface = "wt0";
      hardened = true;
      # Permit direct WireGuard peer connections instead of requiring relays.
      openFirewall = true;
      # Permit NetBird DNS traffic on the NetBird interface only.
      openInternalFirewall = true;
    };
  };

  users.users.${primaryUser}.extraGroups = [ "netbird" ];
}
