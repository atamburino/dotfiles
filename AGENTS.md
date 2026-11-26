# Agent Setup Instructions

If you are setting up **Pi** on this machine from this repository, follow these steps in order without modifying repository files.

## 1. Prerequisites

Verify Node.js and `npm` are installed:

```sh
node -v
npm -v
```

If missing, ask the user to install Node.js (LTS) first and stop.

## 2. Install Pi CLI (if `pi` is not already on `PATH`)

```sh
npm install -g @earendil-works/pi-coding-agent
```

## 3. Install Pi configuration & extension packages

Run the installer for the current OS from the repository root:

- **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\pi\install.ps1
  ```
  *(Pass `-Copy` if symlinks fail or if the user prefers copies.)*

- **macOS / Linux:**
  ```sh
  bash ./pi/install.sh
  ```

This links `settings.json`, `mcp.json`, and `npm/package.json` into `~/.pi/agent/` (backing up any existing files to `*.bak`) and runs `npm install --prefix ~/.pi/agent/npm`.

## 4. Verify & hand off

1. Confirm `pi --version` works.
2. Confirm `~/.pi/agent/settings.json`, `~/.pi/agent/mcp.json`, and `~/.pi/agent/npm/package.json` exist.
3. Tell the user to launch `pi` and run `/login` to authenticate (credentials in `auth.json` are intentionally not stored in this repo).
