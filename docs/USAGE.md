# Usage Guide

How to use the Everything Claude Code (ECC) configuration effectively.

## Quick Commands

### Basic Explain
Explain what a command does:
```bash
gh copilot explain "git rebase main"
```

### Suggest Commands
Get suggestions for what you want to do:
```bash
gh copilot suggest "list files modified in the last hour"
```

## Using Agents

ECC includes specialized agents for different tasks. Route work to the right agent:

### Architecture & Design
For system design decisions:
```bash
# Using the architect agent
gh copilot explain "design a user authentication system"
```

**When to use:**
- Planning new features
- System redesign
- Technology selection
- Scalability concerns

### Security Review
For security concerns:
```bash
# For authentication/authorization issues
gh copilot explain "is this SQL query vulnerable to injection?"
```

**When to use:**
- Code handling user input
- Authentication/authorization
- API endpoints
- Sensitive data handling

### Code Review
For code quality:
```bash
gh copilot explain "review this React component for performance issues"
```

**When to use:**
- After implementing features
- Before merging to main
- Performance concerns
- Maintainability review

### Test-Driven Development
For testing strategy:
```bash
gh copilot explain "write tests for a login function using Jest"
```

**When to use:**
- Writing new features
- Fixing bugs
- Improving test coverage
- Learning TDD

### Performance Optimization
For performance issues:
```bash
gh copilot explain "optimize this database query that's taking 5 seconds"
```

**When to use:**
- Suspected bottlenecks
- Slow API endpoints
- Memory leaks
- Bundle size issues

## Working with Specific Languages

### Python
```bash
gh copilot explain "Python type hints best practices"
```

### TypeScript
```bash
gh copilot explain "fix this TypeScript error: Type 'X' is not assignable to type 'Y'"
```

### Go
```bash
gh copilot explain "implement error handling in Go"
```

### Rust
```bash
gh copilot explain "what does this Rust borrow checker error mean?"
```

### Java
```bash
gh copilot explain "Spring Boot dependency injection patterns"
```

## Common Workflows

### Feature Development (TDD)

1. **Plan the feature**
   ```bash
   gh copilot explain "design a user profile feature with validation"
   ```

2. **Write tests first**
   ```bash
   gh copilot explain "write Jest tests for user profile validation"
   ```

3. **Implement the feature**
   ```bash
   # Code implementation
   ```

4. **Review the code**
   ```bash
   gh copilot explain "review this user profile implementation for bugs"
   ```

5. **Security check**
   ```bash
   gh copilot explain "check this for security vulnerabilities"
   ```

### Bug Fix Workflow

1. **Understand the bug**
   ```bash
   gh copilot explain "why might this API endpoint return 500 on valid input?"
   ```

2. **Write reproduction test**
   ```bash
   gh copilot explain "write a test that reproduces this bug"
   ```

3. **Implement fix**
   ```bash
   # Implement the fix
   ```

4. **Verify solution**
   ```bash
   gh copilot explain "verify this fix handles edge cases"
   ```

### Refactoring Workflow

1. **Review existing code**
   ```bash
   gh copilot explain "suggest improvements for this code maintainability"
   ```

2. **Plan refactoring**
   ```bash
   gh copilot explain "what's the best way to refactor this function?"
   ```

3. **Verify tests pass**
   ```bash
   # Run: npm test
   ```

4. **Implement changes**
   ```bash
   # Implement incrementally
   ```

5. **Verify no regressions**
   ```bash
   # Run: npm test
   ```

## Domain-Specific Usage

### Healthcare Applications
```bash
gh copilot explain "how to securely handle patient PHI data?"
```

### Frontend Development
```bash
gh copilot explain "React component state management best practices"
```

### Backend Development
```bash
gh copilot explain "REST API error handling patterns"
```

### Database Optimization
```bash
gh copilot explain "optimize this PostgreSQL query"
```

### DevOps & Infrastructure
```bash
gh copilot explain "Docker best practices for production"
```

## Tips & Best Practices

### 1. Be Specific
**Good:**
```bash
gh copilot explain "how to validate email addresses in React with regex?"
```

**Bad:**
```bash
gh copilot explain "validation"
```

### 2. Include Context
```bash
gh copilot explain "I have a React component that's re-rendering on every keystroke, what's wrong?"
```

### 3. Ask for Explanations
```bash
gh copilot explain "explain what a closure is in JavaScript"
```

### 4. Request Examples
```bash
gh copilot explain "show me an example of a higher-order component in React"
```

### 5. Get Multiple Perspectives
```bash
gh copilot explain "what are the pros and cons of microservices vs monolith?"
```

## Keyboard Shortcuts

### Copy Output
- macOS: `Cmd + C`
- Linux/Windows: `Ctrl + C`

### Clear Screen
```bash
clear
```

### Search History
```bash
# Search through command history
# Press Ctrl+R on most shells
```

## Combining with Git Workflow

### Pre-commit Review
```bash
# Review changes before committing
gh copilot explain "review my changes for this commit"
```

### PR Description
```bash
# Get help writing PR description
gh copilot explain "write a clear PR description for adding authentication"
```

### Commit Message
```bash
gh copilot explain "write a clear commit message for this change"
```

## Advanced Patterns

### Chain Multiple Prompts
```bash
# First: Understand the problem
gh copilot explain "what's wrong with this function?"

# Second: Get the fix
gh copilot explain "how to fix this?"

# Third: Verify the solution
gh copilot explain "are there edge cases I'm missing?"
```

### Ask for Different Implementations
```bash
# Get recommendation
gh copilot explain "what's the best way to sort an array in JavaScript?"

# Get alternative
gh copilot explain "what are alternative ways to sort arrays in JavaScript?"

# Get performance analysis
gh copilot explain "what's the time complexity of different sorting approaches?"
```

### Build Your Knowledge
```bash
# Learn concepts
gh copilot explain "explain dependency injection in Java"

# See examples
gh copilot explain "show me a Spring Boot dependency injection example"

# Understand best practices
gh copilot explain "what are best practices for dependency injection?"
```

## Interactive Workflow

### Example: Adding Feature to Repository

```bash
# 1. Plan the feature
gh copilot explain "I want to add a user profile page to my React app. What components do I need?"

# 2. Design the data model
gh copilot explain "Design a PostgreSQL schema for user profiles"

# 3. Plan API endpoints
gh copilot explain "What REST API endpoints do I need for user profiles?"

# 4. Write tests first
gh copilot suggest "create tests for user profile API"

# 5. Implement backend
# ... implementation ...

# 6. Review backend
gh copilot explain "Review this user profile API for security issues"

# 7. Implement frontend
# ... implementation ...

# 8. Security check
gh copilot explain "Check this React form for XSS vulnerabilities"

# 9. Final review
gh copilot explain "Review this feature end-to-end"
```

## Troubleshooting

### Command not working
- Ensure GitHub CLI is installed: `which gh`
- Ensure Copilot extension is installed: `gh extension list`
- Authenticate with GitHub: `gh auth login`

### Getting generic responses
- Be more specific in your question
- Include code snippets
- Provide context
- Ask follow-up questions

### Need more detailed help
- See [docs/AGENTS.md](AGENTS.md) for agent reference
- See [docs/TROUBLESHOOTING.md](TROUBLESHOOTING.md)
- Open an issue on GitHub

---

**Happy developing with ECC! 🚀**
