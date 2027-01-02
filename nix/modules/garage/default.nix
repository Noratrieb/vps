{ config, pkgs, name, ... }:
let
  rpcPort = 3901;
  adminPort = 3903;
  garage-client = (
    let
      awsConfig = (pkgs.writeText "config.json" "
          [default]
          region=garage
          endpoint_url = http://127.0.0.1:3900
          s3 =
            addressing_style = path
        ");
    in
    (pkgs.writeShellApplication {
      name = "garage-client";
      runtimeInputs = [ pkgs.awscli2 ];
      text = ''
        AWS_CONFIG_FILE=${awsConfig} AWS_SHARED_CREDENTIALS_FILE=${config.age.secrets.garage_aws_credentials.path} exec aws s3 "$@"
      '';
    })
  );
in
{
  age.secrets.garage_secrets.file = ../../secrets/garage_secrets.age;
  age.secrets.garage_aws_credentials.file = ../../secrets/garage_aws_credentials.age;

  environment.systemPackages = [
    # minio-client?
    garage-client
  ];

  networking.firewall.interfaces.wg0.allowedTCPPorts = [
    rpcPort
    adminPort
  ];

  systemd.services.garage.serviceConfig = {
    Restart = "on-failure";
  };
  services.garage = {
    enable = true;
    package = pkgs.garage_2;
    settings = {
      metadata_dir = "/var/lib/garage/meta";
      data_dir = "/var/lib/garage/data";
      db_engine = "sqlite";
      metadata_auto_snapshot_interval = "6h";

      replication_factor = 3;

      # arbitrary, but a bit higher as disk space matters more than time. she says, cluelessly.
      compression-level = 5;

      rpc_bind_addr = "[::]:${toString rpcPort}";
      rpc_public_addr = "${name}.local:${toString rpcPort}";

      s3_api = {
        s3_region = "garage";
        api_bind_addr = "[::]:3900";
        root_domain = ".s3.garage.internal";
      };

      s3_web = {
        bind_addr = "[::]:3902";
        root_domain = ".web.garage.internal";
        index = "index.html";
      };

      admin = {
        api_bind_addr = "[::]:${toString adminPort}";
      };
    };
    environmentFile = config.age.secrets.garage_secrets.path;
  };
  services.caddy.virtualHosts."garage.noratrieb.dev" = {
    logFormat = "";
    extraConfig = ''
      encode zstd gzip
      reverse_proxy * localhost:3900
    '';
  };
}

