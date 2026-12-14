{ pkgs, lib, name, my-projects-versions, networkingConfig, nixpkgs-path, ... }:
let
  pretense = import (pkgs.fetchFromGitHub my-projects-versions.pretense.fetchFromGitHub);
  quotdd = import (pkgs.fetchFromGitHub my-projects-versions.quotdd.fetchFromGitHub);
  networkConfig = networkingConfig."${name}";
in
{
  deployment.targetHost =
    if networkConfig.publicIPv4 == null
    then name else "${name}.infra.noratrieb.dev";

  # TODO: ensure that the rust programs have frame pointers

  networking.hosts = {
    "${networkingConfig.trilobite.wg.privateIP}" = [ "loki.internal" "pyroscope.internal" "prometheus.internal" ];
    "${networkingConfig.minipc.wg.privateIP}" = [ "immich.internal.noratrieb.dev" ];
  };

  imports = [
    "${builtins.fetchTarball "https://github.com/ryantm/agenix/archive/9edb1787864c4f59ae5074ad498b6272b3ec308d.tar.gz"}/modules/age.nix" # main 2025-08-07
  ];

  nix = {
    nixPath = [ "nixpkgs=${nixpkgs-path}" ];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    traceroute
    dnsutils
    nftables
    htop
  ];

  networking.hostName = name;

  # Swiss german console tty keyboard layout
  console.keyMap = "sg";

  time.timeZone = "Europe/Zurich";
  users.users.root.openssh.authorizedKeys.keys = [
    ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG0n1ikUG9rYqobh7WpAyXrqZqxQoQ2zNJrFPj12gTpP nora@anywhere''
    ''ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAjG3dkEcaBnFtrJMSb0OYiP/CN+sP9ORqiMkpK2N/YVE0D6BxoQ/kODQaFD3TzaXCNM+MMHXcl9GysvT56buq/GTXpvixofhGC55MHlwiV2VkcpuN05S22kDKaSe3UUrEBRMfpYMqRQYL0KJZ/R+YolfaJtVq4C+SckhEmEltL8ibOJQskhrbm+F7QrtGKleXPo+FaRPeFnMy4/dfAplu8MvldcD28Zh6FKL15Lnnx+4nc+AMnB1kZu7c12m6ASskgczHaI9r9VfWDiwLURjx7ErMzL+k6omwUGcehg4r9imzCQLm87jLQ787KJe3+baCTwOtj7zo8UrWjD0BzqcrieZlvgqe+QAu9xeVYM6KgnQC2L5oo/tiQ1NtKcdNa86rmgPnJVnuwtzckPeWyE+pQYvwsXYDXzSBqoPGDdmAWm6e4xkYPDcSManmz5j1F3EcFqU6eN5LfB9gymiiKwaow3ihetAX8YIu78+EZE5ub0m8fLVZQH+PjzS4Y/9ktmg6tUdsNAS3Ij6vDl1tlLVIvJae59r2V/1HZ6LRP8QjOY3/rclByx484GPDU33UZRGxRAI7xJ7Lw2RNn1ZdLc5/m8h/wP4aougB1j4sXtNMziSCHMXgceDwdIaFuXCNcdI6Ca1SmdDcIQquwryf/LgVjc253d2PwL31WJu/5FZynDzorceKTNDj/AE7u5cruJsSgO9H715LUAQZ+qv8pilgnAE+lgRBkI5l0uHOCLC3qhds45OHu8CF+7FJll+52eh9CKjATPP1OsVhegk8bL+AAVsCsz9vtnNae+6s6aJPGsn6clsvJ/n6dAlb4/edK0iJy3/k9UDX3phN+R3xSR30aGF48k388lWKF5clS1V7uf1tXw5Mf/n/jDS/HCwVSskkb3Hs48aoZcmm6/XP7e54R+dqNNsT8us913ug9lQob/nP8HIVCxKjJ+rMHfemf6fkGf46X2hiFh7EBnPUQHD51fGBLSUf0Y+UW4AvyZB4Omgy0tOgDAFd6/CARB0vUE6gp4YP2z1D97kNAsiep3kMOzZOWj1HHkDlF/65szO2D+Kbryc14p5M/pZEJay0iIWGdTPXgUmDQ8HQZ2wwn8HSakuh083RBFTZPs1cxLVNL3OvsJkS3JDC6HCXco4dnIPNonxV4GKhsPDNcYhfC8O3VWITj0/j68AIIKvcAriiw4zDn97zRMFsz832wJpdwDyuyjJvLIARV2V5rRaveZIIAz3wA+5EbJh8RcANs91cYOrbfu0BUXHo/mbELuGjy8JSoyRnFrG3RyA2sP0wRFfvYGsZoTT793ictq5dcbm4AWpa5BvRzQtPeFfo1Bky9ekMUuPv3Y/fsmASaRmtIpMIdJpsfeQwGQRncQmWk7FErQOTsUxGiwsiiuheTh9ghSWCiK0oW89b18P9feU8qmU+DBIff/dE81D6hwGxUuEwPayO0VNO1MXw5PrwOzhs2BSWDm1EpiUiKpDYHrE2kzNPSm8hOk9U/VILvYiX1tojaLJgAW1kyXLywBYA1vod3wvu1FUpTiQttfd7OqDgzzkEZkjbsSX8rhgba3OTFPvSih1ZlBmve2YPemkGhoy6IZNgEaHzD8krFgA6x//vD2ojKwKGwzijYHTGS4wPcZFU6R2Tn0ELYo9WVzxUxhiVJNtmYqhA+MlokmueA5WkFHaodnxEPaHIdWaEsWufQ1Elr9JefccYHwO1dC3iCqS42oIe/lVfYsNqKoMvgZ+CvLs6RwiZx9Jc9UID3Gd5mWJEOnM/ScmrtpI8cVBY5/VfIDTE nora@scrap''
  ];

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = true;
    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
      {
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
    ];

    settings = {
      PasswordAuthentication = false;
      AllowUsers = [ "root" ];
      Banner = "${pkgs.writeText "banner.txt" "meoooooow!! 😼 :3\n"}";
    };
  };
  services.fail2ban = {
    enable = true;
  };
  system.nixos.distroName = "NixOS (gay 🏳️‍⚧️)";

  systemd.services.pretense = {
    description = "pretense connection logger";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
    serviceConfig = {
      DynamicUser = true;
      ExecStart = "${lib.getExe (pretense {inherit pkgs;})}";
      AmbientCapabilities = "CAP_NET_BIND_SERVICE";
      Environment = [
        "PRETENSE_PORTS=23,3306,5432,1521" # telnet,mysql,postgres,oracle
        "PRETENSE_METRICS_PORT=9150"
      ];
      PrivateDevices = true;
      ProtectHome = true;
      ProtectClock = true;
      ProtectKernelLogs = true;
      ProtectHostname = true;
      ProtectKernelTunables = true;
      CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
      ProtectProc = "ptraceable";
      RestrictNamespaces = true;
      MemoryDenyWriteExecute = true;
      ProtectControlGroups = true;
      ProtectKernelModules = true;
      SystemCallArchitectures = "";
      SystemCallFilter = "@system-service";
      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
      ProtectSystem = "strict";
    };
  };
  systemd.services.quotdd = {
    description = "quotdd Quote of The Day Daemon";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
    serviceConfig = {
      DynamicUser = true;
      ExecStart = "${lib.getExe (quotdd {inherit pkgs;})}";
      AmbientCapabilities = "CAP_NET_BIND_SERVICE";
      Environment = [ ];

      PrivateDevices = true;
      ProtectHome = true;
      ProtectClock = true;
      ProtectKernelLogs = true;
      ProtectHostname = true;
      ProtectKernelTunables = true;
      CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
      ProtectProc = "ptraceable";
      RestrictNamespaces = true;
      MemoryDenyWriteExecute = true;
      ProtectControlGroups = true;
      ProtectKernelModules = true;
      SystemCallArchitectures = "";
      SystemCallFilter = "@system-service";
      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
      ProtectSystem = "strict";
    };
  };
  networking.firewall.allowedTCPPorts = [
    23 # telnet, pretense
    3306 # mysql, pretense
    5432 # postgres, pretense
    1521 # oracle, pretense
    17 # quote of the day, quotdd
  ];

  # monitoring

  networking.firewall.interfaces.wg0.allowedTCPPorts = [
    8080 # cadvisor exporter
    9100 # node exporter
    9150 # pretense exporter
    9558 # systemd exporter
  ];
  services.prometheus.exporters = {
    node = {
      enable = true;
    };
    systemd = {
      enable = true;
    };
  };
  services.cadvisor = {
    enable = true;
    listenAddress = "0.0.0.0";
    extraOptions = [
      # significantly decreases CPU usage (https://github.com/google/cadvisor/issues/2523)
      "--housekeeping_interval=30s"
    ];
  };
  /*
    services.promtail = {
    enable = true;
    configuration = {
      server = {
        disable = true;
      };
      clients = [
        { url = "http://loki.internal:3100/loki/api/v1/push"; }
        { url = "http://loki.internal:9428/insert/loki/api/v1/push"; }
      ];
      scrape_configs = [
        {
          job_name = "journal";
          journal = {
            max_age = "24h";
            labels = {
              job = "systemd-journal";
              node = name;
            };
          };
          pipeline_stages = [{
            match = {
              selector = "{unit = \"sshd.service\"} |= \"Invalid user\"";
              stages = [
                { regex = { expression = "Invalid user.*from (?P<ip>.*) port.*"; }; }
                {
                  geoip = {
                    db = pkgs.fetchurl
                      {
                        # Note: You cannot use this for your own usage, this is only for me.
                        url = "https://github.com/noratrieb-mirrors/maxmind-geoip/releases/download/20240922/GeoLite2-City.mmdb";
                        sha256 = "sha256-xRGf2JEaEHpxEkIq3jJnZv49lTisFbygbjxiIZHIThg=";
                      };
                    source = "ip";
                    db_type = "city";
                  };
                }
              ];
            };
          }];
          relabel_configs = [
            {
              source_labels = [ "msg" ];
              target_label = "_msg";
            }
            {
              source_labels = [ "__journal__systemd_unit" ];
              target_label = "unit";
            }
            {
              source_labels = [ "__journal__hostname" ];
              target_label = "host";
            }
            {
              source_labels = [ "__journal_priority_keyword" ];
              target_label = "severity";
              regex = "(.+)";
            }
          ];
        }
      ];
    };
    };
  */

  services.alloy = {
    enable = true;
  };
  systemd.services.alloy.serviceConfig = {
    DynamicUser = lib.mkForce false;
    ProtectClock = true;
    PrivateMounts = true;
    ProtectControlGroups = true;
    ProtectHostname = true;
    LockPersonality = true;
    ProtectKernelTunables = true;
    ProtectHome = true;
    PrivateTmp = true;
    NoNewPrivileges = true;
    RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
    # TODO: find what's required for /proc/kallsyms (it should be CAP_SYSLOG!)
    # CapabilityBoundingSet = "CAP_SYS_PTRACE CAP_BPF CAP_SYSLOG";
  };
  environment.etc."alloy/config.alloy".text = ''
    // ------------ JOURNAL TO LOGS
    loki.source.journal "journal" {
      max_age = "24h"

      labels = {
        job  = "systemd-journal",
        node = "${name}",
      }

      forward_to = [loki.relabel.journal.receiver]
    }

    loki.relabel "journal" {
      forward_to = [loki.write.default.receiver]

      rule {
        source_labels = ["__journal__message"]
        target_label  = "_msg"
      }

      rule {
        source_labels = ["__journal__systemd_unit"]
        target_label  = "unit"
      }

      rule {
        source_labels = ["__journal__hostname"]
        target_label  = "host"
      }

      rule {
        source_labels = ["__journal_priority_keyword"]
        target_label  = "severity"
      }
    }

    loki.write "default" {
      endpoint {
        url = "http://loki.internal:3100/loki/api/v1/push"
      }

      endpoint {
        url = "http://loki.internal:9428/insert/loki/api/v1/push"
      }
    }

    // ------------ PYROSCOPE PARTS

    discovery.process "all" {
      discover_config {
        cgroup_path = true
        container_id = true
      }
    }

    discovery.relabel "alloy" {
      targets = discovery.process.all.targets
      // Filter needed processes
      rule {
          source_labels = ["__meta_process_cgroup_path"]
          regex = "0::/system.slice/.*.service"
          action = "keep"
      }

      rule {
        source_labels = ["__meta_process_cgroup_path"]
        regex = "0::/system.slice/(.*.service)"
        target_label = "service_name"
        action = "replace"
      }
    }

    pyroscope.ebpf "instance" {
      forward_to     = [pyroscope.write.endpoint.receiver]
      targets = discovery.relabel.alloy.output
    }

    pyroscope.write "endpoint" {
      endpoint {
        url = "http://pyroscope.internal:4040"
      }
      external_labels = {
        "instance" = env("HOSTNAME"),
      }
    }
  '';

  deployment.tags = networkingConfig."${name}".tags;
}
