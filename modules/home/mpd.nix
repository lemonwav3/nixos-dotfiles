{ config, ... }:
{
  # MPD server for rmpc (rmpc is only a client)
  services.mpd = {
    enable = true;
    musicDirectory = "${config.home.homeDirectory}/Music";
    extraConfig = ''
      auto_update "yes"
      audio_output {
        type "pipewire"
        name "PipeWire"
      }
    '';
  };
}
