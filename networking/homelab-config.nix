{
  primaryUser, # users to be added to the needed groups
  ...
}:
{
  users.groups.nas-media = {
    members = [ primaryUser ];
    gid = 2001;
  };
}
