{
  description = "mbedtls";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, ... }@inputs: inputs.utils.lib.eachSystem [
    "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin"
  ] (system: let pkgs = import nixpkgs {
        inherit system;
      };
      mbedtls = pkgs.stdenv.mkDerivation {
        pname = "mbedtls";
        version = "0.1.0";
        src = ./.;
        nativeBuildInputs = [
          pkgs.cmake
          (pkgs.python3.withPackages (python-pkgs: [
            python-pkgs.jinja2
            python-pkgs.jsonschema
          ]))
          pkgs.perl
        ];
        fixupPhase = ''
          pwd
          ls
          cp ../LICENSE $out
        '';
      };
  in rec {
    defaultApp = inputs.utils.lib.mkApp { drv = defaultPackage; };
    defaultPackage = mbedtls;
    devShell = pkgs.mkShell {
      buildInputs = [ pkgs.cmake ];
    };
  });
}
