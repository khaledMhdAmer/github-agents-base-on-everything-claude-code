# Installation Guide

Complete step-by-step instructions for installing Everything Claude Code (ECC) configuration.

## Prerequisites

Before you begin, ensure you have:

- **GitHub CLI** (`gh`) - [Install here](https://cli.github.com/)
- **GitHub Account** - with Copilot access
- **macOS, Linux, or Windows (WSL2)** - the target machine
- **Git** - for cloning the repository

## Quick Start (3 Steps)

### Step 1: Clone the Repository

```bash
git clone https://github.com/khaledMhdAmer/github-agents-base-on-everything-claude-code.git
cd github-agents-base-on-everything-claude-code
```

### Step 2: Run Setup

```bash
bash scripts/setup.sh
```

The setup script will:
- Verify GitHub CLI is installed
- Create a backup of existing configuration
- Install custom instructions
- Install agent configuration
- Install skills configuration

### Step 3: Verify Installation

```bash
bash scripts/verify-setup.sh
```

This will verify that all configuration files are in place and the setup is complete.

## Detailed Installation Steps

### On macOS

1. **Install GitHub CLI**
   ```bash
   brew install gh
   ```

2. **Install Copilot Extension** (if not already installed)
   ```bash
   gh extension install github/gh-copilot
   ```

3. **Clone ECC Repository**
   ```bash
   git clone https://github.com/khaledMhdAmer/github-agents-base-on-everything-claude-code.git
   cd github-agents-base-on-everything-claude-code
   ```

4. **Run Setup Script**
   ```bash
   bash scripts/setup.sh
   ```

5. **Verify Installation**
   ```bash
   bash scripts/verify-setup.sh
   ```

Configuration will be installed to:
```
~/Library/Application Support/GitHub CLI/copilot/
```

### On Linux

1. **Install GitHub CLI**
   
   **Ubuntu/Debian:**
   ```bash
   sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-key C99B11DEB97541F0
   sudo apt-add-repository https://cli.github.com/packages
   sudo apt update
   sudo apt install gh
   ```

   **Fedora/RHEL:**
   ```bash
   sudo dnf install 'dnf-command(config-manager)'
   sudo dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo
   sudo dnf install gh
   ```

2. **Install Copilot Extension**
   ```bash
   gh extension install github/gh-copilot
   ```

3. **Clone and Setup**
   ```bash
   git clone https://github.com/khaledMhdAmer/github-agents-base-on-everything-claude-code.git
   cd github-agents-base-on-everything-claude-code
   bash scripts/setup.sh
   bash scripts/verify-setup.sh
   ```

Configuration will be installed to:
```
~/.config/gh/copilot/
```

### On Windows (with WSL2)

1. **Install WSL2** (if not already installed)
   ```powershell
   wsl --install
   ```

2. **Inside WSL2, install GitHub CLI**
   ```bash
   curl -fsSLo /usr/share/keyrings/githubcli-archive-keyring.gpg https://cli.github.com/packages/githubcli-archive-keyring.gpg
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages focal main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
   sudo apt update
   sudo apt install gh
   ```

3. **Install Copilot Extension**
   ```bash
   gh extension install github/gh-copilot
   ```

4. **Clone and Setup**
   ```bash
   git clone https://github.com/khaledMhdAmer/github-agents-base-on-everything-claude-code.git
   cd github-agents-base-on-everything-claude-code
   bash scripts/setup.sh
   bash scripts/verify-setup.sh
   ```

## After Installation

### First Use

Try your first command:

```bash
# Test basic explain functionality
gh copilot explain "git status"

# Test suggest functionality
gh copilot suggest "list all files in a directory"
```

### Configure Authentication

If you haven't authenticated with GitHub yet:

```bash
gh auth login
```

Follow the prompts to authenticate with your GitHub account.

### Update Configuration

To update to the latest ECC configuration:

```bash
cd github-agents-base-on-everything-claude-code
git pull origin main
bash scripts/setup.sh
```

## Troubleshooting

### "gh: command not found"

**Solution:** GitHub CLI is not installed or not in your PATH.
```bash
# Verify installation
which gh

# If not found, reinstall from https://cli.github.com/
```

### "copilot: command not found"

**Solution:** Copilot extension is not installed.
```bash
gh extension install github/gh-copilot
```

### "authentication required"

**Solution:** You need to authenticate with GitHub.
```bash
gh auth login
```

### Configuration files not found

**Solution:** Run setup again from the cloned repository.
```bash
cd github-agents-base-on-everything-claude-code
bash scripts/setup.sh
bash scripts/verify-setup.sh
```

### Permission denied on setup.sh

**Solution:** Make scripts executable.
```bash
chmod +x scripts/setup.sh
chmod +x scripts/verify-setup.sh
bash scripts/setup.sh
```

## Uninstallation

To remove ECC configuration:

1. **Locate configuration directory**
   - macOS: `~/Library/Application Support/GitHub CLI/copilot/`
   - Linux: `~/.config/gh/copilot/`
   - Windows (WSL2): `~/.config/gh/copilot/`

2. **Restore backup** (if available)
   ```bash
   # macOS
   mv ~/Library/Application\ Support/GitHub\ CLI.backup.* \
      ~/Library/Application\ Support/GitHub\ CLI

   # Linux
   mv ~/.config/gh.backup.* ~/.config/gh
   ```

   Or delete configuration files to reset to defaults.

## Keeping Configuration in Sync

To keep your configuration up-to-date across machines:

1. **On original machine** - any updates you make
2. **Commit and push** to the repository
   ```bash
   cd github-agents-base-on-everything-claude-code
   git add .
   git commit -m "Update ECC configuration"
   git push origin main
   ```
3. **On other machines** - pull and re-run setup
   ```bash
   cd github-agents-base-on-everything-claude-code
   git pull origin main
   bash scripts/setup.sh
   ```

## Support

- 📖 See [docs/USAGE.md](USAGE.md) for usage examples
- 🔧 See [docs/TROUBLESHOOTING.md](TROUBLESHOOTING.md) for common issues
- 📚 See [docs/AGENTS.md](AGENTS.md) for agent reference
- 💬 Open an issue on GitHub

---

**Happy coding with ECC! 🚀**
