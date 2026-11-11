{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    headlamp
    k9s
  ];
}
