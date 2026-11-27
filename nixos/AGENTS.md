# NixOS configuration

This is `nixos/` in the `dotfiles` Git repo. Run NixOS commands from this
directory. The flake uses `nixos-unstable`, pinned by `flake.lock`.

- `flake.nix` registers `vm` (the QEMU/KVM guest, running GNOME) and `example`
  (a template for new machines). Don't assume the machine running the agent is
  `vm`.
- `hosts/common/` contains settings shared by all hosts. Put machine-specific
  settings in `hosts/<name>/default.nix` and keep generated hardware settings in
  that host's `hardware-configuration.nix`.
- `modules/` contains reusable features, imported via `modules/default.nix` and
  enabled per host through `modules.*.enable` options.

Validate with `make check` (`nix flake check`). New Nix files must be tracked by
Git before the Git-backed flake can see them. Don't run `make switch`, `make
test`, `make boot`, or `make update` unless requested: they activate or schedule
system changes, or update `flake.lock`. Rebuild targets default to the local
hostname; use `HOSTNAME=vm` to select the VM explicitly when intended.

See `README.md` for rebuild and new-host workflows.
