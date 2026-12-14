# nixos-dotfiles

A dendritic [flake-parts](https://flake.parts/) NixOS configuration for `teal`,
without home-manager. This repository previously used home-manager with a flat
`configuration.nix`/`home.nix` layout.

The app configs were carried over, except that the accidental full foot source
checkout was trimmed to the two files foot actually reads (`foot.ini` and
`themes/noctalia`), and nvim's `.git` directory was dropped.

## Layout

```
.
├── flake.nix                       # inputs + mkFlake (import-tree)
├── flake.lock
├── config/                         # app dotfiles, symlinked into ~/.config
│   ├── foot/
│   ├── niri/
│   ├── noctalia/
│   ├── nvim/
│   └── wireplumber/
└── modules/
    ├── parts.nix                   # flake-parts systems
    ├── hosts/
    │   └── teal/
    │       ├── default.nix         # composes the feature modules
    │       └── hardware.nix        # host-local, nixos-generate-config output
    └── features/
        ├── core.nix                # boot, networking, nix, nix-ld, stateVersion
        ├── users.nix               # user rez + base packages
        ├── audio.nix               # pipewire
        ├── bluetooth.nix
        ├── power.nix               # power-profiles-daemon + upower
        ├── desktop.nix             # ly, niri, xwayland, graphics, portals
        ├── fonts.nix               # nerd fonts
        ├── gaming.nix              # steam, gamemode, unfree predicate
        ├── virtualisation.nix      # docker
        ├── packages.nix            # system + user packages
        ├── shell.nix               # bash aliases, PS1, ~/go/bin PATH
        ├── cursor.nix              # catppuccin cursor, GTK/X11 settings
        ├── xdg.nix                 # xdg.userDirs replacement
        └── dotfiles.nix            # ~/.config symlinks
```

Every file under `modules/` is a flake-parts module. `import-tree` imports them
automatically, including everything under `hosts/<host>/`, so there is no
central import list to maintain.

Shared features live in `modules/features/`; anything specific to one machine
lives in `modules/hosts/<host>/`. Host-local modules are prefixed with the host
name (`teal-hardware`, not `hardware`) because `self.nixosModules` is a single
flake-wide namespace.

### The dendritic bits

A feature exposes a normal NixOS module through flake-parts' built-in
`flake.nixosModules` output:

```nix
# modules/features/audio.nix
{ ... }:
{
  flake.nixosModules.audio = {
    services.pipewire.enable = true;
  };
}
```

The host imports the features by name:

```nix
# modules/hosts/teal/default.nix
{ self, inputs, ... }:
{
  flake.nixosConfigurations.teal = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      self.nixosModules.teal-hardware
      self.nixosModules.core
      self.nixosModules.audio
      # ...
    ];
  };
}
```

To add a feature: add a file in `modules/features/`, expose it as
`flake.nixosModules.<name>`, then add `self.nixosModules.<name>` to the host's
module list. To remove a feature: delete that one line.

To add a host: create `modules/hosts/<name>/default.nix` with a
`flake.nixosConfigurations.<name>` entry, plus `hardware.nix` exposing
`flake.nixosModules.<name>-hardware`. Nothing else needs editing; `import-tree`
picks it up automatically.

> Note: some dendritic examples use `flake.modules.nixos.<name>`. Plain
> flake-parts does not declare that output, so it cannot merge it across files.
> This repo uses `flake.nixosModules.<name>` (the output vimjoyer's example
> uses), which flake-parts does merge.

## Rebuild

```sh
sudo nixos-rebuild switch --flake ~/nixos-dotfiles#teal
```

After the first switch, the `rebuild` shell alias does the same thing.

To test without changing the running system:

```sh
nixos-rebuild build --flake ~/nixos-dotfiles#teal
```

## How home-manager was replaced

| home-manager                          | here                                                        |
| ------------------------------------- | ----------------------------------------------------------- |
| `home.packages`                       | `users.users.rez.packages` in `packages.nix`                |
| `home.sessionPath`                    | `programs.bash.interactiveShellInit` in `shell.nix`         |
| `programs.bash.shellAliases`/`initExtra` | `programs.bash` in `shell.nix` (system-wide)             |
| `home.pointerCursor`                  | `cursor.nix`: session vars, GTK/Xresources, cursor package  |
| `xdg.userDirs`                        | `xdg.nix`: `/etc/xdg/user-dirs.*` + `systemd.tmpfiles`      |
| `xdg.configFile` out-of-store links   | `dotfiles.nix`: `systemd.tmpfiles.rules` with `L+`          |
| `home.stateVersion`                   | dropped; only the NixOS `system.stateVersion` remains       |
| `home.username`/`homeDirectory`       | `users.users.rez.home` in `users.nix`                       |

The dotfile symlinks point at this repo's `config/` directory
(`~/nixos-dotfiles/config`), so edits stay live and do not require a rebuild.

## First-switch note

`systemd.tmpfiles` uses `L+`, which replaces an existing symlink or file at each
target path. The previous home-manager setup left symlinks in `~/.config`, so
those are replaced cleanly on the first activation. If any target is currently
a real directory (for example because you restored a `.backup`), move it out of
the way first:

```sh
mv ~/.config/niri ~/.config/niri.pre-dendritic
```

Then rebuild.

## Inputs

`flake.lock` was seeded from the original repo, so the pinned revisions of
`nixpkgs`, `noctalia`, `zen-browser`, and `opencode` are preserved. The
home-manager input is gone; `flake-parts` and `import-tree` were added.
