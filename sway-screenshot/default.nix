{
  pkgs,
  ...
}:
pkgs.writeShellApplication {
  name = "sway-screenshot";

  runtimeInputs = with pkgs; [
    slurp
    grim
    imagemagick
    wl-clipboard
  ];

  text = builtins.readFile ./sway-screenshot;
}
