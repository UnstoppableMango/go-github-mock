{
  buildGoApplication,
  lib,
  version,
}:
buildGoApplication {
  enableParallelBuilding = true;
  inherit version;
  pname = "generate";
  src = lib.cleanSource ../.;
  modules = ./gomod2nix.toml;
  subPackages = [ "." ];
}
