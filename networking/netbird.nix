{
  primaryUser,
  ...
}:
{
  services.netbird = {
    enable = true;
    ui.enable = true;
    clients.default.hardened = true;
  };

  users.users.${primaryUser}.extraGroups = [ "netbird" ];
}
