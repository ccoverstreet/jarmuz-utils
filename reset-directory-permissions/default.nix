{
  pkgs,
  ...
}:
pkgs.writeShellApplication {
  name = "reset-directory-permissions";
  runtimeInputs = [ pkgs.curl ];
  text = ''
    find "$1" -type d -exec chmod 755 {} +
    find "$1" -type f -exec chmod 644 {} +
  '';
}
