# Dotfiles

Personal configuration files managed with Git and GNU Stow.

## Layout

Each top-level directory is a Stow package. Its contents mirror the paths
where they should be installed relative to `$HOME`.

For example, `nvim/.config/nvim/init.lua` is installed as
`~/.config/nvim/init.lua`.

The `home` package contains laptop home-directory files, including `.bashrc`,
`.vimrc`, `.bash_profile`, `.makepkg.conf`, `.packages.txt`, and
`.packages_AUR.txt`. Do not Stow this package on remote hosts. Their
machine-specific shell files remain local and are not managed by this repository.

The application packages include:

- `agent-prefs` (per-skill preferences for the agent skills)
- `agent-skills`
- `alacritty`
- `claude`
- `codex`
- `dunst`
- `environment`
- `fontconfig`
- `herdr`
- `hypr`
- `matplotlib`
- `mpv`
- `networkmanager-dmenu`
- `nvim`
- `paru`
- `opencode`
- `qtile`
- `ranger`
- `rofi`
- `tmux`
- `tzync`
- `wireplumber`
- `wyspr`
- `zathura`

## Installation

Install GNU Stow using your system package manager, then clone this
repository into `~/.dotfiles`:

```bash
git clone https://github.com/jtavizon98/config_files.git ~/.dotfiles
cd ~/.dotfiles
mkdir -p ~/.config/herdr
```

The real Herdr directory must exist before stowing so Stow links only the
tracked `config.toml` and leaves runtime state in `~/.config/herdr`.

Preview the symlinks Stow will create:

```bash
stow -n -v -t "$HOME" */
```

Install all packages:

```bash
stow -v -t "$HOME" */
```

This full installation is intended for the laptop. On remote hosts, install
only the explicitly required application packages and leave the `home` package
unstowed.

Install only selected packages:

```bash
stow -v -t "$HOME" home nvim tmux
```

Reinstall or update links after changing the layout:

```bash
stow -R -v -t "$HOME" */
```

Remove a package's links without deleting the files in this repository:

```bash
stow -D -v -t "$HOME" nvim
```

## Packages

From the repository root, reinstall the packages listed for the system and
the AUR:

```bash
sudo pacman -Syu
sudo pacman -S --needed - < home/.packages.txt
paru -S --needed - < home/.packages_AUR.txt
```

The package lists may contain packages that have been renamed or removed
since they were created. Review any errors and update the lists as needed.

### AUR build responsiveness

The laptop's `~/.makepkg.conf` limits Make, GCC link-time optimization, CMake,
Cargo and Zstandard package compression to `nproc --ignore=1` jobs (at least
one). This leaves one logical CPU's worth of headroom, not a dedicated physical
core. PKGBUILDs that set their own parallelism can override these defaults.
`~/.config/pacman/makepkg.conf`, if present, takes precedence over this file.

Paru runs makepkg through `nice -n 10` so builds have lower CPU priority than
desktop applications. Direct makepkg calls use the job limits but keep their
normal priority. Both settings apply to new builds without restarting the shell.
Install them with `stow -n -v -t "$HOME" home paru`, then repeat without `-n`.

## Environment Ownership

On the Arch laptop, system executable paths come from `/etc/profile` and its
`/etc/profile.d/` snippets. Alacritty starts Bash as a login shell so those
distribution-maintained files remain authoritative. Do not copy their paths
into `environment.d` or other user configuration.

The laptop `.bashrc` adds only personal prefixes: `~/.local/bin`, `~/.scripts`,
and `~/perl5/bin`. Files under `environment.d` are reserved for graphical
session variables, not `PATH`.

Remote hosts keep their own shell startup files outside this repository. Put
host-wide user-space installations in that host's private shell configuration;
keep virtual environments and toolchain setup owned by the relevant project.

## Updating Configurations

Edit the files in `~/.dotfiles`; the installed files in `$HOME` are
symlinks (except `~/.claude/settings.json`, see [Claude Code](#claude-code)).
Review and commit changes with Git, staging explicit paths:

```bash
git status
git diff
git add <paths>
git commit
git push
```

This repository is public. Each clone has a pre-push leak scan (gitleaks plus
private patterns, installed per clone from the owner's private tooling); it
holds any push whose outgoing commits contain secrets or private hosts, paths
or names. Never bypass it with `--no-verify`.

To add another configuration, create a package directory and mirror its
destination under `$HOME`. For example:

```text
new-app/.config/new-app/config.toml
```

Then install it with:

```bash
stow -t "$HOME" new-app
```

Existing real files can conflict with Stow. Back them up or move them out
of the way before installing a package. Use `stow -n -v` first to preview
the result.

## Local Files

Generated dependencies, caches, secrets, and machine-specific values are
intentionally not tracked. Before using the configurations, create these
local files:

### Qtile local config

```bash
cp qtile/.config/qtile/core/local.example.py \
   ~/.config/qtile/core/local.py
chmod 600 ~/.config/qtile/core/local.py
```

Edit `~/.config/qtile/core/local.py` and set your weather location,
wallpaper path, network interface, and touchpad identifiers. The Qtile config
puts `~/.local/bin` and `~/.scripts` on `PATH` and launches helper scripts by
name.

The example remains in the repository and is excluded from Stow. The local
file is a regular file under `~/.config`, not a symlink into this repository.

### Qtile API secrets

```bash
cp qtile/.config/qtile/secrets.env.example ~/.config/qtile/secrets.env
chmod 600 ~/.config/qtile/secrets.env
```

Set `OPENWEATHER_API_KEY` in the file. Without it Qtile logs a warning and
the bar omits the weather widget.

### Tmux environment

```bash
cp tmux/.config/tmux/scripts/env.local.example.sh \
   ~/.config/tmux/scripts/env.local.sh
chmod 600 ~/.config/tmux/scripts/env.local.sh
```

Place machine-specific exports (private paths and toolchain variables) in
`env.local.sh`.  Source `env.sh` from tmux sessions or shells; it
automatically loads `env.local.sh` when present.

The tracked `env.sh` is installed by Stow. The example is not installed, and
`env.local.sh` remains a regular local file.

### Claude Code

`~/.claude` is a mixed directory: Claude Code writes credentials, sessions,
history, and caches there at runtime, and Stow links the tracked files
alongside them. These entries come from this repository:

```text
~/.claude/CLAUDE.md          -> claude/.claude/CLAUDE.md
~/.claude/settings.base.json -> claude/.claude/settings.base.json
~/.claude/settings-sync      -> claude/.claude/settings-sync
~/.claude/skills             -> claude/.claude/skills -> agent-skills/.agents/skills
```

The `skills` link exposes the shared agent skills to Claude Code without a
second copy.

Because `~/.claude` already exists as a real directory, Stow descends into it
and links only those entries; it does not replace the directory. Everything
else there is local runtime state and is excluded by `.gitignore`.

`~/.claude/settings.json` is a private regular file (mode `0600`) on each host,
not a link. Claude Code writes host state into it: `autoMode` classifier
context (read only from user or managed settings), plugin choices and
per-model effort. `settings.base.json` holds the portable settings
and owns its keys; `settings-sync apply` merges it over the live file, keeping
host-local keys, and `settings-sync check` reports a live file that is still a
link or disagrees with the base. `settings-sync local` lists the host-local key
paths; promote one by copying it into `settings.base.json`. On a new host, run
`~/.claude/settings-sync apply` after stowing. A host that still links
`settings.json` replaces the link with a private copy before pulling the
rename to `settings.base.json`, then stows and applies:

```bash
f=~/.claude/settings.json
cp --remove-destination "$(readlink -f "$f")" "$f" && chmod 600 "$f"
```

`~/.claude/settings.local.json` is project-local settings for sessions started
in `~` only, so host-wide settings and hooks do not belong there.

OpenCode is the authoritative harness:
the global `CLAUDE.md` imports `~/.config/opencode/AGENTS.md`, while per-project
`CLAUDE.md` files link to their repository's `AGENTS.md`. Claude-specific
settings remain here only to support it as a fallback harness.

Claude context defaults limit successful shell output to 12,000 inline
characters; larger output remains available in the file Claude Code names.
`modelSettings` gives Opus 5.5 a 300,000-token auto-compact window with high
effort and the other listed models a 1,000,000-token window.
Subagents launched without an explicit model run on Sonnet
(`env.CLAUDE_CODE_SUBAGENT_MODEL`); an agent definition or an explicit `model`
argument overrides it.
Per-model windows require Claude Code 2.1.288 or later. `/context` shows the
effective window; a CLI or environment override can take precedence.

Use a fresh session to verify the window and settings validation. To roll back,
remove `bashOutputMaxChars` and the `autoCompactWindow` keys from the base,
preserving Opus's `effortLevel`, then delete them from each live file;
`settings-sync apply` does not remove keys. For a one-launch window
override, use `claude --autocompact auto`.

### Codex configuration

OpenCode's `opencode/.config/opencode/AGENTS.md` is the shared global instruction
source for OpenCode and Codex. `codex/.codex/AGENTS.md` links to that source;
both installed global paths resolve to the same file. Keep the user's
primary model and effort. For delegates, use each harness's native controls,
then native cross-harness tools before any permitted shell fallback. The
[benchmark reference](opencode/.config/opencode/model-routing-evidence.md)
separates measured scores and costs from personal ratings.

For the standard Codex home, preview and install with:

```bash
stow -n -v -t "$HOME" codex
stow -v -t "$HOME" codex
```

When `~/.codex` is a symlink or `CODEX_HOME` names a different existing directory,
link only the tracked `AGENTS.md` into the resolved Codex home. Inspect both
paths first and preserve any existing instructions; do not overwrite a file
or replace the Codex home directory. Keep `config.toml`, credentials, caches,
plugins and session state local. This package does not manage them.

Start a new Codex session to load changed global instructions. Existing custom
agents may override explicit spawn choices; check their model and reasoning
settings when a route does not match the policy.

### OpenCode configuration

Global behavioral policy lives in `opencode/.config/opencode/AGENTS.md`.
`opencode.jsonc`, the custom agents, and `cli.json` use native OpenCode V2
configuration. `cli.json` owns portable terminal preferences; do not recreate
the retired V1 `tui.json`. Reusable skills are owned by the shared
`agent-skills` package below.
Use a fresh OpenCode session to verify changed skill discovery; checkpoint
active work before restarting any existing process.

Subagent model defaults use the OpenAI subscription; OpenCode Go is no longer
subscribed. [Global instructions](opencode/.config/opencode/AGENTS.md) own
routing policy. `opencode.jsonc` and `agents/*.md` configure OpenCode. A model
without a `#variant` deliberately uses provider-default effort. Run `opencode
reload` if the running service still reports old routes, then validate with
`opencode debug agents`; existing child sessions retain their stored model
selection. No primary model or credential changes are needed.

### Shared agent skills

`agent-skills/.agents/skills/` is the skill directory used by Codex and
OpenCode (both discover `~/.agents/skills`) and, through `~/.claude/skills`,
Claude Code. The shared scientific skills live in the public
[scientific-agents](https://github.com/jtavizon98/scientific-agents) repository,
checked out as the submodule `agent-skills/.agents/scientific-agents`; each
entry in `skills/` is a relative link `../scientific-agents/skills/<name>`.
Edit, commit and push those skills in the submodule, then commit the new
submodule revision here in the same session; a feature-branch push leaves the
pin alone. On every other host, check that the submodule is clean, then run
`git pull --ff-only` and `git submodule update` here.

`frontend-design` is Anthropic's official plugin, installed in Claude Code with
`claude plugin install frontend-design@claude-plugins-official`; Codex and
OpenCode do not see it.
Clone with `git clone --recurse-submodules`, or run `git submodule update
--init` in an existing clone. Install only this package to share skills without changing
either client's provider, permissions, model, or runtime configuration:

```bash
stow -n -v -t "$HOME" agent-skills
stow -v -t "$HOME" agent-skills
```

Stow also links `~/.agents/scientific-agents`. Do not link `skills/.trash` or
`skills/synced` (Claude's account copies) into `~/.agents/skills`; if a preview
shows them, create the remaining links by hand. Preserve third-party source
attribution and bundled licenses. Keep project-specific skills in each
repository's `.agents/skills`, and project policy, scientific evidence, private
transcripts, host identities, and credentials outside this portable package.

When migrating from the former OpenCode skill directory, inspect exact source
and destination paths first. Preserve existing contents and local edits; move
the skill directories with their resources into this package. Remove only
verified obsolete installation links, including old Codex skill links and the
report-writing link that points back to OpenCode. Do not leave duplicate skill
names in several discovery roots. Preview Stow before installing and verify
discovery in fresh processes of both clients without restarting live work.
Rollback restores the prior source locations and exact links from the migration
record; do not overwrite unrelated skills or runtime state.

These workflows are instruction-only. Scientific coding scales its trace to
the task. Installing a skill does not start workers or approve actions.
Unblocker keeps an assigned executor moving through Herdr waits and routes
questions to the channel the user chose; it never answers permission prompts.

### Herdr configuration

The `herdr` package links only `~/.config/herdr/config.toml`. Herdr writes logs,
session state, and plugin metadata beside that link at runtime; those files are
local, ignored by Git and Stow, and must not be moved into repository history.

Agent integrations are installed per host with `herdr integration install
<agent>` and stay local. For Claude Code, Herdr writes
`~/.claude/hooks/herdr-agent-state.sh` and a `SessionStart` hook with an
absolute path; reinstalling re-adds that exact entry. It is a host-local key of
the private `~/.claude/settings.json`; keep it out of `settings.base.json`.

### Other local files

- Wyspr's `secrets.env` remains local and should use mode `0600`.
- GTK bookmarks (`~/.config/gtk-3.0/bookmarks`) are local only.
- Theme files are generated, not tracked; see [Theme](#theme).
- OpenCode's `node_modules` and package metadata remain local.
- The separate `~/.scripts` repository is not managed here.

OpenCode autoupdates are disabled because replacing the running npm-installed
binary can leave an incomplete package on NFS-backed home directories. Exit all
OpenCode clients before upgrading it manually:

```bash
npm install --global opencode-ai@latest
opencode --version
```

Machine-specific or secret values should be kept in local files. Private files
should be regular files with mode `0600`; do not place them inside this
repository or use `stow --adopt` on them.

When migrating an existing installation, copy private file contents to their
final paths before restowing, remove obsolete symlinks, then run `stow -n -v`
before applying `stow -v`. Generated `__pycache__` directories should not be
stowed.

## Theme

`~/.scripts/toggle_colors` switches between Catppuccin Macchiato (dark) and
Latte (light). Terminals (Alacritty and tmux) deliberately use the darker Mocha
in dark mode; this was chosen on 2026-12-14, so keep it when changing themes.
The tracked configs include small untracked files that only the script writes,
so toggling never modifies this repository:

- Alacritty: `~/.config/alacritty/theme.toml`
- Rofi: `~/.config/rofi/theme.rasi` and `~/.config/rofi/nmdm-colors.rasi`
- Hyprlock: `~/.config/hypr/theme.conf`
- Zathura: `~/.config/zathura/theme` (recolor only)
- Tmux: `~/.config/tmux/theme.conf`
- Dunst: `~/.config/dunst/dunstrc.d/90-theme.conf`
- GTK: `~/.config/gtk-3.0/settings.ini` and `~/.config/gtk-4.0/settings.ini`

After stowing on a new machine, create them once with `toggle_colors dark`.

## Audio routing

The `wireplumber` package uses WirePlumber 0.5 configuration to prefer connected
Bluetooth outputs over USB monitor audio and HDMI. Other outputs remain
available as fallbacks; microphone priorities and audio formats are unchanged.

Install and reload the routing policy (audio may briefly stop):

```bash
stow -n -v -t "$HOME" wireplumber
stow -v -t "$HOME" wireplumber
systemctl --user restart wireplumber
```

A manually selected output overrides these priorities. To return playback to
automatic selection without changing the default microphone, run
`wpctl clear-default 0`.

The package also disables `bluetooth.autoswitch-to-headset-profile`. With it
enabled, WirePlumber does not re-select the profile when A2DP connects after
HFP, so headphones stay on the call profile until reconnected. Recording no
longer switches headphones to HFP; select it manually for calls:

```bash
pactl set-card-profile bluez_card.<address> headset-head-unit
```

## Known Issues

### Wayland screen sharing freezes after one frame

As of 2026-10-13, screen sharing under the Qtile Wayland session shows only the
first frame, in both Zoom and Firefox. `xdg-desktop-portal-wlr` 0.8.4
(installed 2026-09-11, replacing 0.8.2) captures one frame and never requests
another PipeWire buffer. Run it with `-l TRACE -r` to see this. The Arch wiki
setup is already in place: the Qtile config imports `XDG_CURRENT_DESKTOP` and
`WAYLAND_DISPLAY` into the systemd user environment, the local
`~/.config/xdg-desktop-portal/portals.conf` routes ScreenCast to `wlr`, and
`slurp` selects the monitor. Upstream reports:
<https://github.com/void-linux/void-packages/issues/62609>.

Until a newer `xdg-desktop-portal-wlr` ships, share from another device.
Downgrading to 0.8.2 is the reported workaround but is not applied here. After
an update, retest at <https://mozilla.github.io/webrtc-landing/gum_test.html>.

Zoom keeps `enableWaylandShare=true` in the untracked
`~/.config/zoomus.conf`. Do not launch Zoom with `XDG_CURRENT_DESKTOP=GNOME`;
it crashes because the GNOME settings-daemon schemas are not installed.

## License

These configurations are shared as a commons. You are free to study, adapt,
and redistribute them. Please preserve attribution and share substantial
improvements under the same terms.

Licensed under the GNU General Public License version 3.
