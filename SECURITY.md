# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in THIRD-SpacE, please report it by opening a private security advisory on GitHub or by contacting the repository owner directly.

**Do not** open public issues for security vulnerabilities.

## Secret Management

This project uses automated secret scanning via Gitleaks in CI/CD. If a secret is detected:

1. The CI pipeline will fail
2. The detected secret must be rotated/regenerated immediately
3. Contact the repository owner (Arnav Singh, [@code-gamerr](https://github.com/code-gamerr)) to rotate the compromised credential

**Never commit:**
- API keys
- Access tokens
- Private keys
- Passwords
- Database credentials
- Any other sensitive information

Use GitHub Secrets for any sensitive data needed in CI/CD workflows.

## Supported Versions

As this is a vertical slice/demonstration project, security updates apply to the latest commit on the main branch.

## Security Measures

This project implements:
- ✅ Automated secret scanning (Gitleaks)
- ✅ Static security analysis (Semgrep)
- ✅ Dependency scanning (automated)
- ✅ GitHub Actions workflow security

## Contact

For security concerns, contact:
- GitHub: [@code-gamerr](https://github.com/code-gamerr)
