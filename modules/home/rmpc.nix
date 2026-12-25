{ pkgs, ... }:
{
  home.packages = [ pkgs.cava ];

  xdg.configFile = {
    "rmpc/config.ron".source = ./rmpc/config.ron;
    "rmpc/themes/gruvbox.ron".source = ./rmpc/gruvbox.ron;
    "rmpc/notify.sh" = {
      source = ./rmpc/notify.sh;
      executable = true;
    };
  };

  services.mpd.extraConfig = ''
    audio_output {
      type   "fifo"
      name   "cava"
      path   "/tmp/mpd.fifo"
      format "44100:16:2"
    }
  '';
}
