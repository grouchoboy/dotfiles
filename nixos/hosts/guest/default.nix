{ modulesPath, ... }:

{
  imports = [
    (modulesPath + "/profiles/qemu-guest.nix")
    (modulesPath + "/virtualisation/disk-image.nix")
  ];

  networking.hostName = "guest";

  image = {
    format = "qcow2";
    efiSupport = true;
  };

  modules.virtualization.qemu.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  users.users.manu.openssh.authorizedKeys.keyFiles = [ ./manu.pub ];

  system.stateVersion = "26.05";
}
