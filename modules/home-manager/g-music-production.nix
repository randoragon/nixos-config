# Config group for systems with music production support.
{ config, pkgs, spkgs, rsid3, ... }: {
  imports = [
    ./ardour
    ./carla
    ./dussek
    ./easyeffects
    ./midisketch
    ./sox
    ./vitalium
    ./wine  # For yabridge
    ./tal-software
    ./tug-automat
    ./tone3000
  ];

  home.packages = with pkgs; [
    mp3gain rsgain
    (python3.withPackages (ps: with ps; [
      musicbrainzngs
    ]))

    audacity
    x42-plugins       # eq
    distrho-ports
    gxplugins-lv2
    lsp-plugins       # compressors
    tap-plugins
    zam-plugins       # spatial audio
    calf qdelay       # delay plugin
    openav-artyfx     # reverb
    dragonfly-reverb  # reverb
    airwindows-lv2    # Pressure4 colorful compressor
    chow-tape-model
    helm
    geonkick drumgizmo
    vmpk
    hydrogen
    setbfree
    lilypond
    sfizz-ui decent-sampler
    surge-xt ob-xf
    guitarix

    # For running Windows plugins
    yabridge yabridgectl
  ] ++ [ rsid3 ];

  # https://discourse.nixos.org/t/audio-plugins-no-longer-detected-after-switching-to-nix-2-4-flakes/17177/4
  home.sessionVariables = let
    pluginsPath = "${config.xdg.userDirs.extraConfig.ASSETS}/audio/plugins";
  in {
    DSSI_PATH = "${pluginsPath}/dssi:$HOME/.nix-profile/lib/dssi:/run/current-system/sw/lib/dssi:/etc/profiles/per-user/$USER/lib/dssi";
    LADSPA_PATH = "${pluginsPath}/ladspa:$HOME/.nix-profile/lib/ladspa:/run/current-system/sw/lib/ladspa:/etc/profiles/per-user/$USER/lib/ladspa";
    LV2_PATH = "${pluginsPath}/lv2:$HOME/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2:/etc/profiles/per-user/$USER/lib/lv2";
    LXVST_PATH = "$HOME/.nix-profile/lib/lxvst:/run/current-system/sw/lib/lxvst:/etc/profiles/per-user/$USER/lib/lxvst";
    VST2_PATH = "${pluginsPath}/vst2:$HOME/.vst:$HOME/.nix-profile/lib/vst2:$HOME/.nix-profile/lib/vst:/run/current-system/sw/lib/vst2:/run/current-system/sw/lib/vst:/etc/profiles/per-user/$USER/lib/vst2:/etc/profiles/per-user/$USER/lib/vst";
    VST3_PATH = "${pluginsPath}/vst3:$HOME/.nix-profile/lib/vst3:/run/current-system/sw/lib/vst3:/etc/profiles/per-user/$USER/lib/vst3";
    JSFX_PATH = "$HOME/.config/REAPER/Effects";
  };
}
