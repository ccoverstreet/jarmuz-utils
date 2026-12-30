{
  pkgs,
  ...
}:
pkgs.writeShellApplication {
  name = "weather";
  runtimeInputs = [ pkgs.curl ];
  text = ''
    curl wttr.in?m
  '';
}
