# Native Nix packaging

This branch starts from fork commit 6eca986e2024091cd0519c3618141a14cdfdc365 (live download progress). It moves the reviewed build-only recipe from nix-store into the application repository. The default package uses this flake's own source, not upstream Pinchflat. Nixpkgs is locked to the same revision as the reviewed eosbox build.

Build: `nix build --no-link`. Verify release executables and custom modules: `nix flake check`. Neither command launches the app or modifies persistent service data. Initial target: x86_64-linux.

The Nix-only patch delegates yt-dlp updates to Nix. Docker source behavior is unchanged. The current dependency recipe intentionally guards Mix and Yarn inputs; update the dependency packaging when those inputs change rather than removing the guards.

Status: candidate only. Full build and isolated runtime compatibility must pass before nix-store consumes this flake or switches any existing service. Host paths, secrets, service management and backups belong in nix-store, not this public fork.
