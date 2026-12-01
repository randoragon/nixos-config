{ config, lib, ... }: {
  # Symlink MIDISketch configuration.
  # Use activation, because we want the config files to be writeable.
  home.activation = let
    presetsSrc = "$HOME/nixos-config/modules/home-manager/midisketch/MIDISketch";
    presetsDest = "${config.home.homeDirectory}/Documents/Eliotonic/MIDISketch";
    configSrc = ./settings.json;
    configDest = "${config.xdg.configHome}/Eliotonic/MIDISketch/settings.json";
  in {
    midisketchInitialConfig = lib.hm.dag.entryAfter ["writeBoundary"] ''
      run sh -c '
        mkdir -p -- "${presetsDest}/.." "${configDest}/.."
        if [ -e "${presetsDest}" ] && [ ! -L "${presetsDest}" ]; then
            mv -- "${presetsDest}" "${presetsDest}.orig"
        fi
        ln -sfT -- "${presetsSrc}" "${presetsDest}"

        if [ ! -e "${configDest}" ]; then
            cp -- "${configSrc}" "${configDest}"
        fi
      '
    '';
  };
}
