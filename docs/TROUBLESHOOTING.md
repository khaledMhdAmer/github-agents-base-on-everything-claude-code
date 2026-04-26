# Troubleshooting Guide

Solutions for common issues when using Everything Claude Code (ECC).

## Installation Issues

### GitHub CLI Not Found

**Problem:** `gh: command not found`

**Solution:**
1. Verify GitHub CLI is installed:
   ```bash
   which gh
   ```

2. If not found, install it:
   - **macOS:** `brew install gh`
   - **Linux:** Visit https://cli.github.com/
   - **Windows:** Download from https://cli.github.com/

3. Verify installation:
   ```bash
   gh --version
   ```

### Copilot Extension Not Installed

**Problem:** `copilot: command not found` or Copilot commands don't work

**Solution:**
```bash
# Install the Copilot extension
gh extension install github/gh-copilot

# Verify installation
gh extension list
```

### Setup Script Fails

**Problem:** Permission denied on `setup.sh`

**Solution:**
```bash
# Make script executable
chmod +x scripts/setup.sh
chmod +x scripts/verify-setup.sh

# Run setup again
bash scripts/setup.sh
```

### Configuration Directory Not Found

**Problem:** Setup completes but configuration isn't applied

**Solution:**
1. Verify the configuration directory exists:
   - **macOS:** `ls -la ~/Library/Application\ Support/GitHub\ CLI/copilot/`
   - **Linux:** `ls -la ~/.config/gh/copilot/`

2. If not found, run setup again:
   ```bash
   bash scripts/setup.sh
   ```

3. If still not found, create directory manually:
   ```bash
   # macOS
   mkdir -p ~/Library/Application\ Support/GitHub\ CLI/copilot/

   # Linux
   mkdir -p ~/.config/gh/copilot/
   ```

## Authentication Issues

### "Authentication required" Error

**Problem:** Copilot prompts for authentication repeatedly

**Solution:**
```bash
# Login to GitHub
gh auth login

# Follow the prompts to authenticate
# Choose: HTTPS, "Paste an authentication token", or "Login with a web browser"
```

### "Not authenticated" or "Unauthorized"

**Problem:** Commands fail with authentication error

**Solution:**
1. Check GitHub login status:
   ```bash
   gh auth status
   ```

2. If logged out, login again:
   ```bash
   gh auth login
   ```

3. Verify GitHub Copilot access:
   - Go to https://github.com/settings/copilot
   - Ensure Copilot is enabled on your account

### GitHub Copilot Not Available

**Problem:** "GitHub Copilot is not available for your account"

**Solution:**
1. Verify you have GitHub Copilot access
2. Check your GitHub plan at https://github.com/settings/copilot
3. If no access, subscribe to GitHub Copilot

## Verification Failures

### "Custom instructions not found"

**Problem:** Verification test fails for custom instructions

**Solution:**
```bash
# Run setup again
bash scripts/setup.sh

# Verify file exists
# macOS
ls -la ~/Library/Application\ Support/GitHub\ CLI/copilot/custom-instructions.md

# Linux
ls -la ~/.config/gh/copilot/custom-instructions.md
```

### "Agents configuration not found"

**Problem:** Agents configuration missing

**Solution:**
```bash
# Re-run setup from the cloned repo
cd github-agents-base-on-everything-claude-code
bash scripts/setup.sh

# Verify file
# macOS
ls -la ~/Library/Application\ Support/GitHub\ CLI/copilot/agents-config.json

# Linux
ls -la ~/.config/gh/copilot/agents-config.json
```

## Command Issues

### Copilot Command Hangs

**Problem:** `gh copilot` command seems stuck

**Solution:**
1. Press `Ctrl+C` to cancel
2. Try again with a simpler command:
   ```bash
   gh copilot explain "pwd"
   ```

3. If still hanging, check network connection
4. Try authenticating again:
   ```bash
   gh auth login
   ```

### "Command failed" or "Error"

**Problem:** Command returns an error

**Solution:**
1. Verify syntax is correct:
   ```bash
   gh copilot explain "your command here"
   ```

2. Ensure your command is in quotes

3. Try a simpler command:
   ```bash
   gh copilot explain "ls"
   ```

4. Check GitHub status: https://www.githubstatus.com/

### Copilot Returns Unhelpful Responses

**Problem:** Responses aren't relevant or accurate

**Solution:**
1. Be more specific in your prompt:
   - **Bad:** `gh copilot explain "help with my code"`
   - **Good:** `gh copilot explain "why does my React component re-render on every keystroke?"`

2. Include context:
   ```bash
   gh copilot explain "I have a React component with useState, how do I optimize it?"
   ```

3. Ask for specific formats:
   ```bash
   gh copilot explain "show me an example of useState in React"
   ```

4. Ask follow-up questions for more detail

## Platform-Specific Issues

### macOS Issues

#### "Permission denied"

```bash
# Make sure you have write access
ls -ld ~/Library/Application\ Support/GitHub\ CLI/

# If no write access, fix permissions
chmod 755 ~/Library/Application\ Support/GitHub\ CLI/
```

#### Setup script not working

```bash
# Ensure you're using bash, not zsh
bash scripts/setup.sh
```

### Linux Issues

#### "Command not found" after installation

```bash
# Restart shell or source bashrc
source ~/.bashrc

# Or restart terminal
```

#### Permission denied on config directory

```bash
# Create with proper permissions
mkdir -p ~/.config/gh/copilot
chmod 755 ~/.config/gh/copilot
```

### Windows (WSL2) Issues

#### "gh: command not found"

```bash
# Reinstall GitHub CLI inside WSL2
sudo apt-get remove gh
sudo apt-get install gh
```

#### Configuration not persisting

```bash
# Ensure config directory is in Linux filesystem, not Windows
ls -la ~/.config/gh/

# Not in /mnt/c/ (Windows filesystem)
```

## Common Error Messages

### "FAILED: Copilot request failed"

**Cause:** Network or API issue

**Solution:**
```bash
# Check network connection
ping github.com

# Try again after a moment
gh copilot explain "test"

# Check GitHub status
# https://www.githubstatus.com/
```

### "rate limit exceeded"

**Cause:** Too many requests in a short time

**Solution:**
- Wait a few minutes before trying again
- Check your GitHub API rate limits

### "invalid request"

**Cause:** Malformed command

**Solution:**
```bash
# Ensure proper formatting
gh copilot explain "your question"

# Not
gh copilot explain your question
```

### "unauthorized"

**Cause:** Authentication issue

**Solution:**
```bash
# Re-authenticate
gh auth logout
gh auth login
```

## Advanced Troubleshooting

### Check GitHub CLI Version

```bash
gh --version
```

Minimum required: 2.8.0+

### Check Copilot Extension Version

```bash
gh extension list
```

Look for: `github/gh-copilot`

### View Configuration

```bash
# macOS
cat ~/Library/Application\ Support/GitHub\ CLI/copilot/custom-instructions.md

# Linux
cat ~/.config/gh/copilot/custom-instructions.md
```

### Run Verification Script with Debug

```bash
# Run verification with verbose output
bash -x scripts/verify-setup.sh
```

### Check System Information

```bash
# OS
uname -a

# Shell
echo $SHELL

# GitHub CLI
gh --version

# Check ~/.bashrc for conflicts
grep "alias gh" ~/.bashrc
```

## Getting Help

1. **Check Documentation**
   - [INSTALLATION.md](INSTALLATION.md) - Setup guide
   - [USAGE.md](USAGE.md) - Usage examples
   - [AGENTS.md](AGENTS.md) - Agent reference

2. **Search Issues**
   - GitHub Issues on the repository
   - Similar problems might already be solved

3. **Open an Issue**
   - Describe the problem
   - Include your OS and software versions
   - Provide error messages
   - Describe what you've tried

4. **Try Fresh Setup**
   ```bash
   # Backup current config
   # Remove current installation
   # Run setup again
   bash scripts/setup.sh
   ```

## Still Having Issues?

If you've tried these solutions and still have problems:

1. Collect information:
   ```bash
   gh --version
   gh extension list
   gh auth status
   uname -a
   ```

2. Check verification results:
   ```bash
   bash scripts/verify-setup.sh
   ```

3. Open an issue on GitHub with:
   - Problem description
   - Steps to reproduce
   - Output from above commands
   - What you've already tried

---

**Last Updated:** 2026-04-26
