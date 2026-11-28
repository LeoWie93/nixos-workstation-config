# { primaryUser, ... }:
# {
#   virtualisation.docker = {
#     enable = true;
#     autoPrune = {
#       enable = true;
#       dates = "weekly";
#     };
#     rootless = {
#       enable = false; # default false
#     };
#     daemon = {
#       settings = {
#         log-driver = "json-file";
#         log-opts = {
#           max-size = "10m";
#           max-file = "3";
#         };
#       };
#     };
#   };
#
#   users.users.${primaryUser}.extraGroups = [ "docker" ];
# }
