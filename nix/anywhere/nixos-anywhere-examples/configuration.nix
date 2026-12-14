{ modulesPath
, lib
, pkgs
, ...
} @ args:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    (modulesPath + "/profiles/qemu-guest.nix")
    ./disk-config.nix
  ];
  boot.loader.grub = {
    # no need to set devices, disko will add all devices that have a EF02 partition to the list already
    # devices = [ ];
    efiSupport = true;
    efiInstallAsRemovable = true;
  };
  services.openssh.enable = true;

  environment.systemPackages = map lib.lowPrio [
    pkgs.curl
    pkgs.gitMinimal
  ];

  users.users.root.openssh.authorizedKeys.keys =
    [
      # change this to your ssh key
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG0n1ikUG9rYqobh7WpAyXrqZqxQoQ2zNJrFPj12gTpP nora"
      "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAjG3dkEcaBnFtrJMSb0OYiP/CN+sP9ORqiMkpK2N/YVE0D6BxoQ/kODQaFD3TzaXCNM+MMHXcl9GysvT56buq/GTXpvixofhGC55MHlwiV2VkcpuN05S22kDKaSe3UUrEBRMfpYMqRQYL0KJZ/R+YolfaJtVq4C+SckhEmEltL8ibOJQskhrbm+F7QrtGKleXPo+FaRPeFnMy4/dfAplu8MvldcD28Zh6FKL15Lnnx+4nc+AMnB1kZu7c12m6ASskgczHaI9r9VfWDiwLURjx7ErMzL+k6omwUGcehg4r9imzCQLm87jLQ787KJe3+baCTwOtj7zo8UrWjD0BzqcrieZlvgqe+QAu9xeVYM6KgnQC2L5oo/tiQ1NtKcdNa86rmgPnJVnuwtzckPeWyE+pQYvwsXYDXzSBqoPGDdmAWm6e4xkYPDcSManmz5j1F3EcFqU6eN5LfB9gymiiKwaow3ihetAX8YIu78+EZE5ub0m8fLVZQH+PjzS4Y/9ktmg6tUdsNAS3Ij6vDl1tlLVIvJae59r2V/1HZ6LRP8QjOY3/rclByx484GPDU33UZRGxRAI7xJ7Lw2RNn1ZdLc5/m8h/wP4aougB1j4sXtNMziSCHMXgceDwdIaFuXCNcdI6Ca1SmdDcIQquwryf/LgVjc253d2PwL31WJu/5FZynDzorceKTNDj/AE7u5cruJsSgO9H715LUAQZ+qv8pilgnAE+lgRBkI5l0uHOCLC3qhds45OHu8CF+7FJll+52eh9CKjATPP1OsVhegk8bL+AAVsCsz9vtnNae+6s6aJPGsn6clsvJ/n6dAlb4/edK0iJy3/k9UDX3phN+R3xSR30aGF48k388lWKF5clS1V7uf1tXw5Mf/n/jDS/HCwVSskkb3Hs48aoZcmm6/XP7e54R+dqNNsT8us913ug9lQob/nP8HIVCxKjJ+rMHfemf6fkGf46X2hiFh7EBnPUQHD51fGBLSUf0Y+UW4AvyZB4Omgy0tOgDAFd6/CARB0vUE6gp4YP2z1D97kNAsiep3kMOzZOWj1HHkDlF/65szO2D+Kbryc14p5M/pZEJay0iIWGdTPXgUmDQ8HQZ2wwn8HSakuh083RBFTZPs1cxLVNL3OvsJkS3JDC6HCXco4dnIPNonxV4GKhsPDNcYhfC8O3VWITj0/j68AIIKvcAriiw4zDn97zRMFsz832wJpdwDyuyjJvLIARV2V5rRaveZIIAz3wA+5EbJh8RcANs91cYOrbfu0BUXHo/mbELuGjy8JSoyRnFrG3RyA2sP0wRFfvYGsZoTT793ictq5dcbm4AWpa5BvRzQtPeFfo1Bky9ekMUuPv3Y/fsmASaRmtIpMIdJpsfeQwGQRncQmWk7FErQOTsUxGiwsiiuheTh9ghSWCiK0oW89b18P9feU8qmU+DBIff/dE81D6hwGxUuEwPayO0VNO1MXw5PrwOzhs2BSWDm1EpiUiKpDYHrE2kzNPSm8hOk9U/VILvYiX1tojaLJgAW1kyXLywBYA1vod3wvu1FUpTiQttfd7OqDgzzkEZkjbsSX8rhgba3OTFPvSih1ZlBmve2YPemkGhoy6IZNgEaHzD8krFgA6x//vD2ojKwKGwzijYHTGS4wPcZFU6R2Tn0ELYo9WVzxUxhiVJNtmYqhA+MlokmueA5WkFHaodnxEPaHIdWaEsWufQ1Elr9JefccYHwO1dC3iCqS42oIe/lVfYsNqKoMvgZ+CvLs6RwiZx9Jc9UID3Gd5mWJEOnM/ScmrtpI8cVBY5/VfIDTE nora@scrap"
    ] ++ (args.extraPublicKeys or [ ]); # this is used for unit-testing this module and can be removed if not needed

  system.stateVersion = "24.05";
}
