let
  dns1 = builtins.readFile ./keys/dns1.pub;
  dns2 = builtins.readFile ./keys/dns2.pub;
  dimetrodon = builtins.readFile ./keys/dimetrodon.pub;
  diplodocus = builtins.readFile ./keys/diplodocus.pub;
  trilobite = builtins.readFile ./keys/trilobite.pub;
  triceratops = builtins.readFile ./keys/triceratops.pub;
  ptilodus = builtins.readFile ./keys/ptilodus.pub;
  minipc = builtins.readFile ./keys/minipc.pub;
in
{
  "widetom_bot_token.age".publicKeys = [ dimetrodon ];
  "widetom_config_toml.age".publicKeys = [ dimetrodon ];
  "docker_registry_password.age".publicKeys = [ dimetrodon ];
  "hugochat_db_password.age".publicKeys = [ dimetrodon ];
  "openolat_db_password.age".publicKeys = [ dimetrodon ];
  "minio_env_file.age".publicKeys = [ dimetrodon trilobite ];
  "garage_secrets.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "garage_aws_credentials.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "caddy_s3_key_secret.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "registry_htpasswd.age".publicKeys = [ dimetrodon ];
  "registry_s3_key_secret.age".publicKeys = [ dimetrodon ];
  "grafana_admin_password.age".publicKeys = [ trilobite ];
  "loki_env.age".publicKeys = [ trilobite ];
  "backup_s3_secret.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "s3_mc_admin_client.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "killua_env.age".publicKeys = [ dimetrodon ];
  "forgejo_s3_key_secret.age".publicKeys = [ dimetrodon ];
  "upload_files_s3_secret.age".publicKeys = [ dimetrodon ];
  "pyroscope_s3_secret.age".publicKeys = [ trilobite ];
  "restic_backup.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "generic_backup_password.age".publicKeys = [ dimetrodon diplodocus trilobite triceratops ptilodus ];
  "website_s3_key_write.age".publicKeys = [ dimetrodon ]; # only used by Noratrieb/website GHA
  "does_it_build_private_key.age".publicKeys = [ triceratops ];
  "immich_secrets.age".publicKeys = [ minipc ];
  "paperless_env.age".publicKeys = [ minipc ];
  "hedgedoc_env.age".publicKeys = [ dimetrodon ];
  "knot_dns_acme_dns_01_key_config.age".publicKeys = [ dns1 dns2 ];
  "knot_dns_acme_dns_01_key_envvar.age".publicKeys = [ ptilodus minipc ];
  "wg_private_dns1.age".publicKeys = [ dns1 ];
  "wg_private_dns2.age".publicKeys = [ dns2 ];
  "wg_private_dimetrodon.age".publicKeys = [ dimetrodon ];
  "wg_private_diplodocus.age".publicKeys = [ diplodocus ];
  "wg_private_trilobite.age".publicKeys = [ trilobite ];
  "wg_private_triceratops.age".publicKeys = [ triceratops ];
  "wg_private_ptilodus.age".publicKeys = [ ptilodus ];
  "wg_private_minipc.age".publicKeys = [ minipc ];
}
