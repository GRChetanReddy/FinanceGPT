# Contributing to FinanceGPT

Thank you for your interest in contributing! This document provides guidelines and instructions for contributing to the FinanceGPT project.

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Focus on the code, not the person
- Help others learn and grow

## Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork**: `git clone https://github.com/YOUR_USERNAME/FinanceGPT.git`
3. **Create a feature branch**: `git checkout -b feature/your-feature-name`
4. **Set up development environment** (see [SETUP.md](./SETUP.md))

## Development Workflow

### Backend Contributions

1. Create your feature in `financegpt_backend/`
2. Write tests in `tests/`
3. Ensure code passes:
   - `pytest` - Tests
   - `black .` - Formatting
   - `ruff check .` - Linting
   - `mypy app/` - Type checking

### Frontend Contributions

1. Create your feature in `financegpt_web/`
2. Write tests in `__tests__/`
3. Ensure code passes:
   - `npm test` - Tests
   - `npm run lint` - Linting
   - `npm run type-check` - Type checking

## Commit Guidelines

- Use clear, descriptive commit messages
- Follow conventional commits: `type(scope): description`
- Examples:
  - `feat(auth): add JWT token refresh`
  - `fix(documents): handle PDF parsing errors`
  - `docs(setup): update installation instructions`

## Pull Request Process

1. **Push to your fork**: `git push origin feature/your-feature-name`
2. **Create a pull request** with:
   - Clear title and description
   - Reference any related issues
   - Screenshots for UI changes
3. **Address feedback** from reviewers
4. **Wait for approval** before merging

## Reporting Issues

- Use GitHub Issues to report bugs
- Provide:
  - Clear description
  - Steps to reproduce
  - Expected behavior
  - Actual behavior
  - Environment details (OS, versions, etc.)

## Licensing

By contributing, you agree that your contributions will be licensed under the Apache License 2.0.

## Questions?

Feel free to:
- Open a GitHub discussion
- Contact the maintainers
- Join our community chat

Thank you for contributing! 🚀
