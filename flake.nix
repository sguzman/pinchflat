{
  description = "Pinchflat fork with live download progress and native Nix packaging";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { self, nixpkgs }: let
    # Initial supported platform: the existing x86_64-linux deployment.
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    package = import ./nix/package.nix { inherit pkgs; source = self.outPath; };
  in {
    packages.${system} = {
      default = package;
      pinchflat = package;
    };
    checks.${system}.fork-release = pkgs.runCommand "pinchflat-fork-release-check" {} ''
      test -x ${package}/bin/pinchflat
      test -x ${package}/bin/migrate
      for module in ProgressTracker ProgressOutput; do
        test -n "$(find ${package} -name "Elixir.Pinchflat.Downloading.$module.beam" -print -quit)"
      done
      touch "$out"
    '';
  };
}
