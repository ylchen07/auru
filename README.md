# `auru` — Zero-LLVM Arch Linux AUR Helper & Pacman Wrapper

A fast, lightweight alternative to [`paru`](https://github.com/morganamilo/paru) written in 100% pure [Ichor](https://ichorlang.org/) (`v0.24.0`).

Compiles from source in **<100 ms** with zero Rust, zero Cargo, zero LLVM, and zero `libalpm` compile-time headers — producing a ~200 KB standalone native binary for Linux x86-64 and ARM64.

## Features

- **`paru`-style CLI**:
  - `auru` — full system + AUR (+ `-git` VCS) upgrade (`-Syu`)
  - `auru <term...>` — combined official repo + AUR search with numbered interactive install
  - `auru -Ss <term...>` — search official repos + AUR (`--aur`/`-a`, `--repo`, `--json`)
  - `auru -Si <pkg...>` — show package info from repos or AUR (`--json`)
  - `auru -S <pkg...>` — install repo + AUR packages with recursive AUR dependency resolution, cycle-safe topological build order, PKGBUILD diff/review, `--asdeps`/`--asexplicit`/`--ignore`/`--overwrite`, and optional `--removemake` (`makepkg -sri`)
  - `auru -Syu` / `auru -Sua` / `auru -Qua` — system + AUR upgrades and update checks using built-in Arch `vercmp` + SQLite `-git` VCS tracking (`--devel`/`--nodevel`, `--gendb`)
  - `auru -G <pkg...>` — clone AUR PKGBUILD repo(s) into the current directory
  - `auru -Sc` / `auru -Scc` — clean pacman & `auru` clone cache
  - Full `pacman` passthrough for `-R`, `-Q`, `-U`, `-F`, `-D`, `-T` (auto-`sudo` / `doas` when needed)
- **ANSI Color Output**: `--color auto|always|never` (respects `NO_COLOR` and TTY detection).
- **TOML configuration**: `~/.config/auru/config.toml` (`auru config` prints a starter template).
- **Shell completion & LLM skill**: `auru completion zsh|bash` and `auru --skill`.

## Install

Download a prebuilt Linux binary from [GitHub Releases](https://github.com/ylchen07/auru/releases):

| Platform | Binary |
|---|---|
| Linux (x86-64) | `auru-<version>-linux-x64` |
| Linux (ARM64) | `auru-<version>-linux-arm64` |

```sh
# Example for Arch Linux x86-64:
curl -fsSL https://github.com/ylchen07/auru/releases/latest/download/auru-0.2.0-linux-x64 -o ~/.local/bin/auru
chmod +x ~/.local/bin/auru
```

### Shell Completion

Add to `~/.zshrc` (or `~/.bashrc` with `bash`):

```sh
command -v auru >/dev/null 2>&1 && source <(auru completion zsh)
```

## Configuration

```sh
mkdir -p ~/.config/auru && auru config > ~/.config/auru/config.toml
```

```toml
aur_url = "https://aur.archlinux.org"
clone_dir = "~/.cache/auru/clone"
sudo_bin = "sudo"
pacman_bin = "pacman"
makepkg_bin = "makepkg"
pager = ""
makepkg_flags = ""
skip_review = false
bottom_up = true
clean_after = false
```

## Build & Test

```sh
make check
make test
make build
make dist VERSION=0.1.0
```

## License

[MIT](LICENSE)
