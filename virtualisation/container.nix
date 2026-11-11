{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    crane
  ];
}
