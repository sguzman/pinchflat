# Native package for this fork; the flake supplies its own source tree.
{pkgs, source}: let
  lib = pkgs.lib;
in
  assert pkgs.pinchflat.version == "2025.9.26";
  pkgs.pinchflat.overrideAttrs (old: {
    src = source;
    patches = (old.patches or []) ++ [./nix-managed-yt-dlp.patch];
    # Reuse upstream Mix/Yarn fixed-output dependency derivations. The
    # reviewed fork has identical mix.exs, mix.lock and assets/yarn.lock.
    # Verify again in the build, before compilation.
    postPatch = (old.postPatch or "") + ''
      test "$(${pkgs.git}/bin/git hash-object mix.exs)" = 27e5f856bc13c96bccaec373549c759df3121a3e
      test "$(${pkgs.git}/bin/git hash-object mix.lock)" = c316d72bb529df21c6e1e57ee83cce77759d014e
      test "$(${pkgs.git}/bin/git hash-object assets/yarn.lock)" = 5d8ae6d9a727199427213c3092eaf3e7c990b5a3
    '';
    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [pkgs.makeWrapper];
    postInstall = (old.postInstall or "") + ''
      wrapProgram "$out/bin/pinchflat" --prefix PATH : ${lib.makeBinPath [
        pkgs.ffmpeg
        pkgs.deno
        pkgs.coreutils
        pkgs.bash
        pkgs.curl
        pkgs.zip
        pkgs.unzip
        pkgs.openssh
        pkgs.jq
        pkgs.procps
      ]}
    '';
  })
