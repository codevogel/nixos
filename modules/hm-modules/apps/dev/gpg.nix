{
  lib,
  pkgs,
  osConfig,
  ...
}:

{
  config = lib.mkIf osConfig.my.features.system.gpg.enable {
    programs.gpg.enable = true;

    services.gpg-agent = {
      enable = true;
      enableZshIntegration = true;
      # Cache the passphrase for 8 hours
      defaultCacheTtl = 28800;
      maxCacheTtl = 28800;
      # Terminal passphrase prompt on all machines
      pinentry.package = pkgs.pinentry-curses;
    };

    # Sign all commits and tags with this host's key, set per host via
    # my.features.system.gpg.signingKey. With no key (null), git picks
    # the secret key matching the committer email.
    programs.git.signing = {
      format = "openpgp";
      key = osConfig.my.features.system.gpg.signingKey;
      signByDefault = true;
    };
  };
}
