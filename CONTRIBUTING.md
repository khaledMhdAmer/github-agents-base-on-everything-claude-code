# Contributing to Everything Claude Code (ECC)

Thank you for your interest in contributing to ECC! This document provides guidelines and instructions for contributing.

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Help others learn and grow
- Report issues professionally

## How to Contribute

### 1. Reporting Issues

Found a bug or have a suggestion?

1. Check if the issue already exists
2. Open a new issue with:
   - Clear title describing the problem
   - Detailed description
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior
   - Your environment (OS, gh version, etc.)

### 2. Suggesting Improvements

Have an idea to improve ECC?

1. Check if the suggestion already exists
2. Open a new issue with:
   - "Feature Request:" prefix in the title
   - Clear description of the improvement
   - Why this improvement is needed
   - How it benefits users

### 3. Submitting Pull Requests

#### Before Starting

- Fork the repository
- Create a feature branch: `git checkout -b feature/your-feature-name`
- Make sure you're starting from the latest main

#### Making Changes

1. **Add/Update Agents or Skills**
   - Update `copilot-config/agents-config.json` or `copilot-config/skills-config.json`
   - Update corresponding documentation
   - Test your changes locally

2. **Update Documentation**
   - Update relevant markdown files in `docs/`
   - Keep examples current
   - Maintain clarity and conciseness

3. **Update Setup Scripts**
   - Test scripts on multiple platforms (macOS, Linux, Windows/WSL2)
   - Update documentation if scripts change
   - Maintain backward compatibility

4. **Update Custom Instructions**
   - Update `copilot-config/custom-instructions.md`
   - Ensure changes align with ECC principles
   - Add examples if introducing new concepts

#### Commit Guidelines

- Use Conventional Commits format:
  ```
  feat: add new skill for X
  fix: resolve issue with setup script
  docs: update installation guide
  refactor: reorganize agent configuration
  test: add verification tests
  ```

- Write clear, descriptive commit messages
- One logical change per commit
- Reference issues: `Closes #123`

#### Testing Before Submit

- [ ] Run setup script: `bash scripts/setup.sh`
- [ ] Run verification: `bash scripts/verify-setup.sh`
- [ ] Read through all changes one more time
- [ ] Update documentation if needed

#### Pull Request Process

1. Push to your fork
2. Create a PR with:
   - Clear title describing the change
   - Description of what changed and why
   - Link to related issues
   - Note any breaking changes

3. Respond to review feedback
4. Keep commits clean and focused

## Adding New Skills

### Structure

Skills should be added to `copilot-config/skills-config.json`:

```json
{
  "name": "my-skill",
  "description": "Clear, concise description of what this skill does"
}
```

### Documentation

Document the skill in `docs/SKILLS.md`:
```markdown
### My Skill
**Name:** `my-skill`
**Category:** [Category]
**When to use:** 
- Use case 1
- Use case 2

**Example:**
\`\`\`
gh copilot explain "example of using this skill"
\`\`\`
```

### Naming Conventions

- Use kebab-case: `my-new-skill`
- Be specific: `react-hooks-patterns` not `react-patterns`
- Match the area: `security-*`, `testing-*`, etc.

## Adding New Agents

### Structure

Agents should be added to `copilot-config/agents-config.json`:

```json
{
  "name": "my-agent",
  "displayName": "My Agent Name",
  "description": "What this agent does",
  "useCase": "When to use this agent",
  "capabilities": ["cap1", "cap2"]
}
```

### Documentation

Document in `docs/AGENTS.md`:
```markdown
## My Agent
**Name:** `my-agent`
**Type:** [specialist/language-specific/domain-specific]
**Best for:** Describe the use case

**Capabilities:**
- Capability 1
- Capability 2

**When to use:**
- Scenario 1
- Scenario 2

**Example:**
\`\`\`bash
gh copilot explain "example prompt"
\`\`\`
```

### Naming Conventions

- Descriptive names: `security-reviewer` not `sr`
- Use hyphens: `my-new-agent`
- Include specialty: `typescript-reviewer` not `reviewer`

## Documentation Guidelines

### Markdown Style

- Use clear headings (H1-H4)
- Use code blocks with language specification
- Use lists for multiple items
- Add examples for complex concepts
- Keep paragraphs short

### Examples

Provide:
- Command-line examples
- Code snippets
- Real-world use cases
- Expected output

### Keep Current

- Update docs when changing code
- Fix broken links
- Update version numbers
- Remove outdated information

## Development Workflow

### Setup Development Environment

```bash
# Clone your fork
git clone https://github.com/YOUR-USERNAME/github-agents-base-on-everything-claude-code.git
cd github-agents-base-on-everything-claude-code

# Create feature branch
git checkout -b feature/my-feature

# Make your changes...

# Test locally
bash scripts/setup.sh
bash scripts/verify-setup.sh
```

### Commit & Push

```bash
# Commit with descriptive message
git commit -m "feat: add my new feature"

# Push to your fork
git push origin feature/my-feature
```

### Create Pull Request

Go to GitHub and create a PR from your fork to the main repository.

## Code Style

### JSON Files

- Use 2-space indentation
- Keep line length reasonable
- Sort keys alphabetically when possible
- Validate JSON syntax

### Markdown Files

- Use 4-space indentation for code blocks
- Use fenced code blocks with language
- Keep line length < 100 characters
- Use consistent heading style

### Shell Scripts

- Use bash (shebang: `#!/bin/bash`)
- Check for errors: `set -e`
- Quote variables: `"$VAR"`
- Use descriptive variable names
- Add comments for complex logic

## Review Process

### What to Expect

- Constructive feedback from maintainers
- Suggestions for improvement
- Requests for additional documentation
- Testing and verification

### How to Respond

- Address feedback promptly
- Push new commits (don't force push)
- Explain if you disagree respectfully
- Ask for clarification if needed

## Recognition

Contributors will be recognized in:
- GitHub PR discussions
- Project README (major contributions)
- Release notes (for significant features)

## Questions?

- Open a discussion on GitHub
- Check existing issues and PRs
- Review documentation

---

## Areas Needing Help

We'd especially appreciate contributions in:

1. **Documentation**
   - Improve existing docs
   - Add examples
   - Fix typos

2. **New Skills**
   - Language-specific patterns
   - Framework expertise
   - Domain knowledge

3. **New Agents**
   - Language reviewers
   - Build resolvers
   - Domain specialists

4. **Setup Scripts**
   - Platform testing
   - Error handling
   - Improved UX

5. **Examples**
   - Real-world workflows
   - Language-specific examples
   - Advanced patterns

Thank you for contributing to ECC! 🙏

---

**Last Updated:** 2026-04-26
