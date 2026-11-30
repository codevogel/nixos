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

    # Sign all commits and tags. With no explicit key, git picks the
    # secret key matching the committer email.
    programs.git.signing = {
      format = "openpgp";
      key = null;
      signByDefault = true;
    };
  };
}
