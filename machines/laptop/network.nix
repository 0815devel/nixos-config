{ ... }:

{
  networking = {
    hostName = "laptop";
    domain = "home.lboos.xyz";

    networkmanager = {
        enable = true;
        wifi.powersave = true;
    };

    firewall.enable = true;
  };

  users.users."admin".extraGroups = [ "networkmanager" ];
}
