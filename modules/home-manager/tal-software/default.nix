{ config, lib, pkgs, ... }: {
  # Copy starting TAL plugins configurations.
  # Use activation, because we want the config files to be writeable.
  home.activation = let
    configSrc = "$HOME/nixos-config/modules/home-manager/tal-software/.toguaudioline";
    configDest = "${config.home.homeDirectory}/.toguaudioline";
    configTalDrumFavoriteKitsSrc = "$HOME/nixos-config/modules/home-manager/tal-software/.toguaudioline/TAL-Drum/kits_favorites.txt";
    configTalDrumFavoriteKitsDest = "${config.home.homeDirectory}/.toguaudioline/TAL-Drum/kits_favorites.txt";
    configTalDrumFavoriteSamplesSrc = "$HOME/nixos-config/modules/home-manager/tal-software/.toguaudioline/TAL-Drum/samples_favorites.txt";
    configTalDrumFavoriteSamplesDest = "${config.home.homeDirectory}/.toguaudioline/TAL-Drum/samples_favorites.txt";
    configTalFilterPresetsSrc = "${configDest}/TAL-Filter-2/presets";
    configTalFilterPresetsDest = "${config.xdg.userDirs.extraConfig.ASSETS}/audio/presets/TAL-Filter-2";
  in {
    talSoftwareInitialConfig = lib.hm.dag.entryAfter ["writeBoundary"] ''
      run sh -c '
        if [ ! -e "${configDest}" ]; then
            cp -r -- "${configSrc}" "${configDest}"
        fi

        mkdir -p -- "${configTalFilterPresetsSrc}/.."
        if [ -e "${configTalFilterPresetsSrc}" ] && [ ! -L "${configTalFilterPresetsSrc}" ]; then
            mv -- "${configTalFilterPresetsSrc}" "${configTalFilterPresetsSrc}.orig"
        fi
        ln -sfT -- "${configTalFilterPresetsDest}" "${configTalFilterPresetsSrc}"

        mkdir -p -- "${configTalDrumFavoriteKitsDest}/.."
        if [ -e "${configTalDrumFavoriteKitsDest}" ] && [ ! -L "${configTalDrumFavoriteKitsDest}" ]; then
            mv -- "${configTalDrumFavoriteKitsDest}" "${configTalDrumFavoriteKitsDest}.orig"
        fi
        ln -sfT -- "${configTalDrumFavoriteKitsSrc}" "${configTalDrumFavoriteKitsDest}"

        mkdir -p -- "${configTalDrumFavoriteSamplesDest}/.."
        if [ -e "${configTalDrumFavoriteSamplesDest}" ] && [ ! -L "${configTalDrumFavoriteSamplesDest}" ]; then
            mv -- "${configTalDrumFavoriteSamplesDest}" "${configTalDrumFavoriteSamplesDest}.orig"
        fi
        ln -sfT -- "${configTalDrumFavoriteSamplesSrc}" "${configTalDrumFavoriteSamplesDest}"
      '
    '';
  };
}
