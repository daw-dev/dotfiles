# Dotfiles

Modular Arch Linux dotfiles managed with **Nushell** (`install.nu`) and per-program `install-info.toml` manifests.

## Layout

Each program lives in its own directory:

```text
<program>/
├── config/            # Config files symlinked to ~/.config/<program> (or custom path)
└── install-info.toml  # Package dependencies, symlink mappings, and post-install hooks
```

Keeping config files inside `config/` prevents `install-info.toml` from appearing inside `~/.config/<program>`.

## Quick Start (Fresh Machine)

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh
```

`bootstrap.sh` installs `git`, `base-devel`, `nushell`, and `paru` (if missing), then executes `nu install.nu --all`.

## Usage (`install.nu`)

```nushell
# List available programs
nu install.nu --list

# Preview everything without changing anything
nu install.nu --all --dry-run

# Install everything (packages + symlinks + hooks)
nu install.nu --all

# Install only specific programs (resolves depends_on automatically)
nu install.nu hypr nvim

# Relink configs only (skip packages and post_install hooks)
nu install.nu --all --only-links
```

Existing files or mismatched symlinks at target locations are automatically backed up to `<target>.bak.<timestamp>` before linking.

## Adding a Program

Create `<program>/config/` and `<program>/install-info.toml`:

```toml
depends_on = ["other-program"]

[packages]
arch = ["package-name"]
aur = ["aur-package-name"]

[links]
"config" = "~/.config/<program>"

[hooks]
post_install = ["some-setup-command"]
```
