{
  description = "Printable Point-Free Challenge worksheet";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages.default = pkgs.runCommand "point-free-worksheet" {
          nativeBuildInputs = [ pkgs.texliveSmall ];
        } ''
          export HOME="$TMPDIR"
          cp ${./point-free.tex} point-free.tex
          pdflatex -halt-on-error -interaction=nonstopmode point-free.tex
          install -Dm644 point-free.pdf "$out/point-free.pdf"
        '';
      });
}
