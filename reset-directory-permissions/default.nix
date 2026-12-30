{
  pkgs,
  ...
}:
pkgs.writeShellApplication {
  name = "weather";
  runtimeInputs = [ pkgs.curl ];
  text = ''
    find "$1" -type d -exec chmod 755 {} +
    find "$1" -type f -exec chmod 644 {} +
  '';
}
