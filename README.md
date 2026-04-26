# Everything Claude Code (ECC) - Global Configuration

A complete, production-grade AI coding configuration inspired by Everything Claude Code principles. This repository provides a reusable setup for GitHub Copilot CLI with custom instructions, agent configurations, and best practices.

## 🎯 What's Included

- **Global Custom Instructions** — ECC principles for consistent, high-quality AI-assisted development
- **Agent Configurations** — Specialized agents for architecture, security, testing, code review, and more
- **Skills Library** — 100+ specialized skills for different domains and languages
- **Setup Scripts** — Automated installation and configuration
- **Documentation** — Complete setup and usage guides

## 🚀 Quick Start

### Prerequisites
- macOS, Linux, or Windows (with WSL2)
- GitHub Copilot CLI installed
- Git

### Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/khaledMhdAmer/github-agents-base-on-everything-claude-code.git
   cd github-agents-base-on-everything-claude-code
   ```

2. **Run the setup script:**
   ```bash
   bash scripts/setup.sh
   ```

3. **Verify installation:**
   ```bash
   bash scripts/verify-setup.sh
   ```

## 📚 Directory Structure

```
.
├── README.md                    # This file
├── CONTRIBUTING.md              # Contribution guidelines
├── LICENSE                       # License information
│
├── copilot-config/
│   ├── custom-instructions.md   # Global ECC custom instructions
│   ├── agents-config.json       # Agent definitions and settings
│   ├── skills-config.json       # Available skills catalog
│   └── rules.yaml               # Repository rules and patterns
│
├── scripts/
│   ├── setup.sh                 # Main setup script
│   ├── verify-setup.sh          # Verify configuration
│   ├── install-skills.sh        # Install specific skills
│   └── backup-config.sh         # Backup existing configuration
│
├── docs/
│   ├── INSTALLATION.md          # Detailed installation guide
│   ├── USAGE.md                 # How to use the configuration
│   ├── AGENTS.md                # Agent reference documentation
│   ├── SKILLS.md                # Skills catalog and descriptions
│   └── TROUBLESHOOTING.md       # Common issues and solutions
│
└── examples/
    ├── copilot-cli-usage.md     # CLI usage examples
    └── workflow-examples.md      # Common workflow patterns
```

## 🔧 Configuration Files

### Custom Instructions (`copilot-config/custom-instructions.md`)
Core ECC principles that guide all AI-assisted development:
- Agent-First architecture routing
- Test-Driven Development
- Security-First validation
- Immutability and state management
- Planning before execution

### Agents Configuration (`copilot-config/agents-config.json`)
Specialized agents for different tasks:
- Architecture & Design
- Code Review & Quality
- Security & Compliance
- Testing & QA
- Build & Deployment
- And many more...

### Skills Configuration (`copilot-config/skills-config.json`)
100+ skills covering:
- Language-specific patterns (Python, TypeScript, Go, Rust, Java, etc.)
- Framework expertise (React, Django, Spring Boot, etc.)
- Domain knowledge (healthcare, finance, logistics, etc.)
- Tools & infrastructure

## 💡 Key Principles

### Must Always
- ✅ Delegate to specialized agents for domain tasks
- ✅ Write tests before implementation
- ✅ Validate all inputs and protect secrets
- ✅ Follow established repository patterns
- ✅ Keep contributions focused and reviewable
- ✅ Run linters/tests after changes

### Must Never
- ❌ Include sensitive data (API keys, tokens, secrets)
- ❌ Submit untested changes
- ❌ Bypass security checks
- ❌ Duplicate functionality without reason
- ❌ Ship code without testing
- ❌ Force-push to protected branches

## 🛠️ First-Time Setup on New Machine

```bash
# 1. Clone this repo
git clone https://github.com/khaledMhdAmer/github-agents-base-on-everything-claude-code.git
cd github-agents-base-on-everything-claude-code

# 2. Run setup
bash scripts/setup.sh

# 3. Verify
bash scripts/verify-setup.sh

# 4. Start using!
gh copilot explain "git status"
```

For detailed instructions, see [INSTALLATION.md](docs/INSTALLATION.md).

## 📖 Documentation

- **[Installation Guide](docs/INSTALLATION.md)** — Step-by-step setup instructions
- **[Usage Guide](docs/USAGE.md)** — How to use agents and skills effectively
- **[Agent Reference](docs/AGENTS.md)** — Detailed agent capabilities
- **[Skills Catalog](docs/SKILLS.md)** — Available skills and when to use them
- **[Troubleshooting](docs/TROUBLESHOOTING.md)** — Solutions for common issues
- **[CLI Examples](examples/copilot-cli-usage.md)** — Real-world usage examples
- **[Workflow Patterns](examples/workflow-examples.md)** — Common development patterns

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on:
- Adding new skills
- Improving documentation
- Reporting issues
- Submitting pull requests

## 📋 Available Skills

This configuration includes 100+ skills across multiple categories:

**Languages & Frameworks:**
- Python, Go, Rust, Java, Kotlin, C++, C#, JavaScript/TypeScript, Swift, Dart/Flutter, Perl, and more
- React, Django, Spring Boot, FastAPI, NestJS, Laravel, Rails, and more

**Domains:**
- Healthcare (CDSS, EMR, PHI compliance)
- Finance (billing, trading)
- DevOps & Infrastructure
- Mobile (iOS, Android, Multiplatform)
- Data Science & ML

**Tools & Practices:**
- API Design & Testing
- Database (PostgreSQL, ClickHouse)
- CI/CD & GitHub Actions
- Security & Compliance
- Performance Optimization

See [docs/SKILLS.md](docs/SKILLS.md) for the complete catalog.

## 🎓 Core ECC Principles at a Glance

| Principle | What It Means | Example |
|-----------|---------------|---------|
| **Agent-First** | Route work to specialists | Use security-reviewer for auth code |
| **Test-Driven** | Write tests before implementation | Write tests, then implement |
| **Security-First** | Validate inputs, protect secrets | Never commit API keys |
| **Immutability** | Prefer explicit state changes | Use immutable updates in state |
| **Plan Before Execute** | Break complex work into phases | Create plan.md for multi-step tasks |
| **Search Before Build** | Check existing patterns first | Look for similar code before inventing |

## 🚦 Getting Started with Agents

```bash
# Use the architect agent for system design
gh copilot explain "Design a user authentication system"

# Use code-reviewer for quality assurance
gh copilot explain "Review this function for bugs"

# Use security-reviewer for security concerns
gh copilot explain "Is this SQL query vulnerable to injection?"

# Use tdd-guide for test-driven development
gh copilot explain "Write tests for a login function"
```

## ⚡ Quick Commands

```bash
# Setup on new machine
bash scripts/setup.sh

# Verify configuration is working
bash scripts/verify-setup.sh

# Install additional skills
bash scripts/install-skills.sh

# Backup your current configuration
bash scripts/backup-config.sh

# Update from this repo
git pull origin main
bash scripts/setup.sh
```

## 📞 Support

- 📖 Check [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) for common issues
- 💬 Open an issue on GitHub
- 📚 Read the [Usage Guide](docs/USAGE.md)

## 📄 License

See [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

This configuration is inspired by **Everything Claude Code (ECC)** — a comprehensive framework for AI-assisted software engineering that emphasizes:
- Quality and consistency
- Security and best practices
- Agent specialization
- Measurable outcomes

---

**Made with ❤️ for better AI-assisted development**

Last updated: 2026-04-26
