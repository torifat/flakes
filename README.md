# flakes

Custom Nix packages with auto-updating sources via [nvfetcher](https://github.com/berberman/nvfetcher).

## Packages

<!-- pkgs start -->
| Package | Description | Version |
|---------|-------------|---------|
| [aeronaut](https://github.com/torifat/aeronaut) | SwiftUI status bar for macOS and AeroSpace, with animated workspace and calendar pills | `0.1.10` |
| [awakened-poe-trade](https://github.com/SnosMe/awakened-poe-trade) | Path of Exile trading companion tool | `3.30.103` |
| [exiled-exchange-2](https://kvan7.github.io/Exiled-Exchange-2) | Price checker overlay for Path of Exile 2 | `1.0.104` |
| [gitstatusd-lite]() | Lightweight gitstatusd replacement for powerlevel10k | `0.1.0` |
| [googlesans-code](https://github.com/googlefonts/googlesans-code) | Google Sans Code variable fonts (Roman + Italic) | `v7.001` |
| [miaoyan](https://github.com/tw93/MiaoYan) | Lightweight Markdown app to help you write great sentences | `4.14.0` |
| [open-super-whisper](https://github.com/Starmel/OpenSuperWhisper) | macOS dictation app | `0.1.0` |
| [prek](https://github.com/j178/prek) | Better pre-commit, re-engineered in Rust | `v0.6.1` |
| [pvetui](https://github.com/devnullvoid/pvetui) | Terminal UI for Proxmox VE | `1.4.6` |
| [qylock](https://github.com/Darkkal44/qylock) | Qylock SDDM themes | `4bf1400a0383695fb6d3e12b28c35f996a3db9a4` |
| [rusty-path-of-building](https://github.com/meehl/rusty-path-of-building) | A cross-platform runtime for Path of Building and Path of Building 2 | `v0.3.7` |
| [scalpel](https://github.com/scalpelpoe/scalpel) | Path of Exile 1 and 2 overlay and price checker | `1.0.9` |
| [sf-mono-liga-bin](https://github.com/shaunsingh/SFMono-Nerd-Font-Ligaturized) | SFMono Nerd Font Ligaturized | `dc5a3e6fcc2e16ad476b7be3c3c17c2273b260ea` |
| [sf-symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols) | Tool that provides consistent, highly configurable symbols for apps | `7` |
| [steam](https://store.steampowered.com/) | Steam client for macOS (self-updating bootstrapper) | `1.0` |
| [steamcmd](https://developer.valvesoftware.com/wiki/SteamCMD) | Steam command-line tools for macOS (self-updating bootstrapper; x86_64 via Rosetta) | `1.0` |
| [tdarr-node](https://tdarr.io) | Distributed transcode automation | `3.13.00` |
| [television](https://github.com/alexpasmantier/television) | Blazingly fast general purpose fuzzy finder TUI | `0.15.9` |
| [worktrunk](https://github.com/max-sixty/worktrunk) | Worktrunk is a CLI for Git worktree management, designed for parallel AI agent workflows | `v0.85.1` |
<!-- pkgs end -->

## Usage

Add the flake input and apply the overlay:

```nix
{
  inputs.flakes.url = "github:torifat/flakes";

  outputs = { nixpkgs, flakes, ... }: {
    # NixOS
    nixosConfigurations.myHost = nixpkgs.lib.nixosSystem {
      modules = [
        { nixpkgs.overlays = [ flakes.overlays.default ]; }
      ];
    };

    # nix-darwin
    darwinConfigurations.myHost = nix-darwin.lib.darwinSystem {
      modules = [
        { nixpkgs.overlays = [ flakes.overlays.default ]; }
      ];
    };
  };
}
```

### Home Manager Modules

Some packages ship with Home Manager modules. You can import them all at once with `homeManagerModules.default`, or pick individual ones:

```nix
# All modules
home-manager.users.myUser = {
  imports = [ flakes.homeManagerModules.default ];
};

# Individual module
home-manager.users.myUser = {
  imports = [ flakes.homeManagerModules.awakened-poe-trade ];
};
```

### Binary cache

CI builds every package for `aarch64-darwin` and `x86_64-linux` and pushes the results to [rifat.cachix.org](https://rifat.cachix.org). Add it to your NixOS or nix-darwin config:

```nix
nix.settings = {
  extra-substituters = [ "https://rifat.cachix.org" ];
  extra-trusted-public-keys = [
    "rifat.cachix.org-1:fGsDn1VSmzo+Fgz55h+Glc3zT6GXCdyD3EVbdAOw0co="
  ];
};
```

The overlay builds packages against your nixpkgs, so they only come from the cache when your nixpkgs is the same revision as the one in this flake's `flake.lock`. CI moves that revision to the latest `nixpkgs-unstable` every 6 hours. To stay on it, make your nixpkgs follow this flake's:

```nix
inputs = {
  flakes.url = "github:torifat/flakes";
  nixpkgs.follows = "flakes/nixpkgs";
};
```

`nix flake update flakes` then updates both. If you rebuild before CI has finished building a new nixpkgs revision, those packages build locally.

If you keep your own nixpkgs, use `flakes.packages.${system}.<name>` for the packages you want cached instead of taking them from the overlay.
