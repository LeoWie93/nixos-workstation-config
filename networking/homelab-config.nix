{
  primaryUser, # users to be added to the needed groups
  ...
}:
{
  users.groups.nas-media = {
    members = [ primaryUser ];
    gid = 2001;
  };

  fileSystems."/home/${primaryUser}/Documents/music" = {
    device = "192.168.0.41:/srv/media/music";
    fsType = "nfs";
    options = [
      "nfsvers=4"
      "x-systemd.automount"
      "x-systemd.mount-timeout=5s"
      "x-systemd.idle-timeout=5min"
    ];
  };
}
