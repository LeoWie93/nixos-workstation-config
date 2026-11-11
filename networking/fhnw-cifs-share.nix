{ primaryUser, ... }:
{
  fileSystems."/home/${primaryUser}/Documents/fhnw_mount/modules" = {
    device = "//fs.edu.ds.fhnw.ch/data";
    fsType = "cifs";

    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "soft"
      "uid=${primaryUser}"
      "gid=users"
      "credentials=/etc/fhnw-smb-credentials"
      "iocharset=utf8"
      "vers=3.0"
    ];
  };

  fileSystems."/home/${primaryUser}/Documents/fhnw_mount/context" = {
    device = "//fs.edu.ds.fhnw.ch/e_18_data11";
    fsType = "cifs";

    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "soft"
      "uid=${primaryUser}"
      "gid=users"
      "credentials=/etc/fhnw-smb-credentials"
      "iocharset=utf8"
      "vers=3.0"
    ];
  };
}
