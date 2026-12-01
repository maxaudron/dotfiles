{
  config,
  lib,
  pkgs,
  work,
  ...
}:

{
  options.my.tools.work = {
    enable = lib.mkEnableOption "work";
  };

  config = lib.mkIf config.my.tools.work.enable {
    my.tools.kubernetes.enable = true;
    home.packages =
      with pkgs;
      [
        ansible
        terraform

        (azure-cli.override { withImmutableConfig = false; })
        (google-cloud-sdk.withExtraComponents [ google-cloud-sdk.components.gke-gcloud-auth-plugin ])
        awscli2
        aws-adfs

        vault
        openstackclient
      ]
      ++ (with work.packages.${pkgs.system}; [
        # bootstrap
        # ansible-run
      ]);

    home.sessionVariables = {
      VAULT_ADDR = "https://vault.de.clara.net";
    };

    programs.fish.functions = {
      vkl = "vault login -method=ldap \"password=$(pass show work/maximilian.manz@mgt.de.clara.net | head -n1)\"";
      vkv = "vault kv $argv[1] -mount=secret $argv[2..-1]";
    };
  };
}
