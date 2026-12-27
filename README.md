# sast-demo

A small playground for static security checks on pull requests.
The code has planted problems. Do not deploy it.

| Tool | Checks | On a pull request |
| --- | --- | --- |
| [Semgrep](https://semgrep.dev/docs/) | Python code, with public rules and [our own rule](.semgrep/rules.yml) | New findings only |
| [gitleaks](https://github.com/gitleaks/gitleaks) | Secrets | Every commit in the pull request |
| [zizmor](https://docs.zizmor.sh/) | GitHub Actions files | All workflow files |

Everything runs from [ci-security.yml](.github/workflows/ci-security.yml).
Findings fail a pull request. Runs on `main` and the weekly run check
everything and only report.

`app/main.py` has an old problem on `main` (`verify=False`). It shows up in the
full scan and does not block new pull requests.

The API key in the gitleaks example is random text. It opens nothing.
