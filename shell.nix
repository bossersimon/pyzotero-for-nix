# shell.nix
let
  pkgs = import <nixpkgs> {};

  python = pkgs.python3.override {
    self = python;
    packageOverrides = pyfinal: pyprev: {
      pyzotero = pyfinal.callPackage ./pyzotero.nix { 
        
        httpx = pkgs.python3Packages.httpx.overrideAttrs (oldAttrs: {
          version = "0.28.1";
          src = pkgs.fetchPypi {
            pname = "httpx";
            version = "0.28.1";
            hash = "sha256-demMXxaw81tWeFb1l/Bv8icKN0RwpcI5IkJSjj4+Qvw=";
          };
        });

      };
    };
  };

in pkgs.mkShell {
  packages = [
    (python.withPackages (python-pkgs: [
      python-pkgs.tenacity
      python-pkgs.requests
      python-pkgs.pyzotero
      python-pkgs.nameparser
      python-pkgs.pyyaml
    ]))
  ];
}
