{ lib, config, pkgs, ... }: {
  home.activation = let
    configSrc = "/home/pcache/nixos-config/modules/home-manager/tug-automat/TugAutomat.settings";
    configDest = "${config.home.homeDirectory}/2Rule/TugAutomat.settings";
  in {
    # Copy config to allow changes
    tugAutomatconfig = lib.hm.dag.entryAfter ["writeBoundary"] ''
      run sh -c '
        mkdir -p -- "${configDest}/.."
        if [ ! -e "${configDest}" ]; then
            cp -- "${configSrc}" "${configDest}"
        fi
      '
    '';
  };
}
