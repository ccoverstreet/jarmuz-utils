{
  pkgs,
  ...
}:
pkgs.python3Packages.buildPythonApplication {
  pname = "battery-health";
  version = "0.1.0";
  pyproject = true;
  src = ./.;
  build-system = [ pkgs.python3Packages.setuptools ];
  meta.mainProgram = "battery-health";
}
