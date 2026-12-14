{ ... }:

{
  services.mpd = {
    enable = true;
    musicDirectory = "/mnt/mitsuki/music";
    network.listenAddress = "127.0.0.1";
    network.port = 6600;

    extraConfig = ''
      audio_output {
        type   "pipewire"
        name   "PipeWire"
      }

      audio_output {
        type   "fifo"
        name   "Visualizer"
        path   "/tmp/mpd.fifo"
        format "44100:16:2"
      }
    '';
  };
}
