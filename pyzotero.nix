# pyzotero.nix

let
  unstable = import <nixpkgs-unstable> {};
in
{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  wheel,
  setuptools-scm,
  feedparser,
  pytz,
  bibtexparser,
  # httpx ? import <nixpkgs-unstable> { } .python3Packages.httpx,
  httpx #? unstable.python3Packages.httpx
}:

buildPythonPackage rec {
  pname = "pyzotero";
  version = "1.6.8";

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-rCKuWfi24hb8q/f2RPvlmhR59JEACxjZ2RK17cf8WS4=";
  };

  # do not run tests
  doCheck = false;

  # specific to buildPythonPackage, see its reference
  pyproject = true;
  build-system = [
    setuptools
    wheel
    setuptools-scm
  ];

  # Runtime dependencies
  propagatedBuildInputs = [
    feedparser
    pytz
    bibtexparser
    httpx
  ];
}
