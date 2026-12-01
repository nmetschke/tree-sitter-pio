{ lib, buildGrammar }:
let
  cargoToml = fromTOML (builtins.readFile ./Cargo.toml);
in
buildGrammar {
  language = "pio";
  inherit (cargoToml.package) version;
  src = lib.sources.cleanSource ./.;
  meta = {
    homepage = "https://github.com/nmetschke/tree-sitter-pio";
    license = lib.licenses.mit;
  };
}
