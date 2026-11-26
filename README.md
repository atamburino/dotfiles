# dotfiles

Personal dotfiles for macOS, Linux, and Windows.

- **Setting up Pi on a new machine?** Jump to [Pi](#pi) (or point an agent at [`AGENTS.md`](AGENTS.md)).
- **Setting up a new Mac?** See [Steps to bootstrap a new Mac](#steps-to-bootstrap-a-new-mac).

---

## Pi

Configuration for the [`pi`](https://www.npmjs.com/package/@earendil-works/pi-coding-agent) coding agent lives under [`pi/`](pi/).

### What's tracked

- [`pi/agent/settings.json`](pi/agent/settings.json) — default provider/model, thinking level, UI preferences, and Pi packages.
- [`pi/agent/mcp.json`](pi/agent/mcp.json) — MCP server configuration.
- [`pi/agent/npm/package.json`](pi/agent/npm/package.json) — pinned npm package dependencies for Pi extensions.

> **Note:** Credentials (`auth.json`), session history (`sessions/`), cached model catalogs (`models-store.json`), platform binaries (`bin/`), and tool-managed extensions (such as Orca-managed files) are intentionally excluded.

### Setup on a new machine

1. Install the Pi CLI (requires Node.js):

```sh
npm install -g @earendil-works/pi-coding-agent
```

2. Link the Pi config and install its extension packages:

**Windows (PowerShell):**

```powershell
powershell -ExecutionPolicy Bypass -File .\pi\install.ps1
```

*(Pass `-Copy` if you prefer copying files instead of symlinking.)*

**macOS / Linux:**

```sh
bash ./pi/install.sh
```

3. Launch `pi` and authenticate your providers (`/login`).

---

## Steps to bootstrap a new Mac

1. Install Apple's Command Line Tools, which are prerequisites for Git and Homebrew.

```zsh
xcode-select --install
```


2. Clone repo into new hidden directory.

```zsh
# Use SSH (if set up)...
git clone git@github.com:atamburino/dotfiles.git ~/.dotfiles

# ...or use HTTPS and switch remotes later.
git clone https://github.com/atamburino/dotfiles.git ~/.dotfiles
```


3. Create symlinks in the Home directory to the real files in the repo.

```zsh
# There are better and less manual ways to do this;
# investigate install scripts and bootstrapping tools.

ln -s ~/.dotfiles/.zshrc ~/.zshrc
ln -s ~/.dotfiles/.gitconfig ~/.gitconfig
ln -s ~/.dotfiles/.tmux.conf ~/.tmux.conf
```


4. Install Homebrew, followed by the software listed in the Brewfile.

```zsh
# These could also be in an install script.

# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Then pass in the Brewfile location...
brew bundle --file ~/.dotfiles/Brewfile

# ...or move to the directory first.
cd ~/.dotfiles && brew bundle
```


## TODO List

- Learn how to use [`defaults`](https://macos-defaults.com/#%F0%9F%99%8B-what-s-a-defaults-command) to record and restore System Preferences and other macOS configurations.
- Organize these growing steps into multiple script files.
- Automate symlinking and run script files with a bootstrapping tool like [Dotbot](https://github.com/anishathalye/dotbot).
- Revisit the list in [`.zshrc`](.zshrc) to customize the shell.
- Make a checklist of steps to decommission your computer before wiping your hard drive.
- Create a [bootable USB installer for macOS](https://support.apple.com/en-us/HT201372).
- Integrate other cloud services into your Dotfiles process (Dropbox, Google Drive, etc.).
- Find inspiration and examples in other Dotfiles repositories at [dotfiles.github.io](https://dotfiles.github.io/).