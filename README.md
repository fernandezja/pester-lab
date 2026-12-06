# pester-lab
PowerShell and Pester examples, experiments, and practical scenarios for learning unit testing, mocking, infrastructure validation, and DevOps automation

[Pester](https://pester.dev/) is the ubiquitous test and mock framework for PowerShell

[![CI Pester tests](https://github.com/fernandezja/pester-lab/actions/workflows/ci.yml/badge.svg)](https://github.com/fernandezja/pester-lab/actions/workflows/ci.yml)

## Objectives

- Learn and practice PowerShell testing
- Explore Pester features and capabilities
- Implement unit and integration tests
- Mock external dependencies
- Validate infrastructure and deployments
- Integrate automated tests into CI/CD pipelines
- Explore real-world DevOps scenarios

## Technologies

- PowerShell 7+
- Pester
- Docker
- GitHub Actions
- ADO (Azure DevOps) Pipelines

## Getting Started

Install Pester:

`Install-Module -Name Pester -Scope CurrentUser -Force`

Run all tests:

`Invoke-Pester -Path ./examples -Output Detailed`

## Script Examples

Run these commands from the repository root using PowerShell 7.4 or later:

| Action | Command |
| --- | --- |
| Install dependencies | `./scripts/Install-Dependencies.ps1` |
| Run all tests | `./scripts/Invoke-Tests.ps1` |
| Run the Hello Force example | `./scripts/Invoke-Tests.ps1 -Example "01-hello-starwars-force-greeting"` |
| Run tests with coverage | `./scripts/Invoke-Tests.ps1 -CodeCoverage` |
| Run unit tests | `./scripts/Invoke-Tests.ps1 -Tag "Unit"` |
| Run in CI/CD | `./scripts/Invoke-Tests.ps1 -CI` |
| Run in CI/CD with coverage | `./scripts/Invoke-Tests.ps1 -CI -CodeCoverage` |

The `-Tag "Unit"` command runs only tests tagged `Unit`; the Hello Force example is not currently tagged.

## References

- https://pester.dev/
- https://github.com/pester/Pester
- https://learn.microsoft.com/powershell/

## License

MIT
