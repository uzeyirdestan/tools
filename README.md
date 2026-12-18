# win64-tooling

Offline security-tooling bundle for Windows x64. Everything is self-contained:
no internet is required on the target machine.

## Contents

| Path | What | Version |
|---|---|---|
| `tools/semgrep/wheels/` | 67 win_amd64 wheels (semgrep + deps, py3.10-3.15) | 1.190.0 |
| `tools/semgrep/rules/` | semgrep-rules registry: 2192 rule files, all languages | latest |
| `tools/sublime/sublime_text_portable_x64.tar.gz` | Sublime Text portable | build 4192 |

## Setup (Windows)

Run from PowerShell, inside this repo root:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\setup.ps1                # installs everything
.\setup.ps1 -SkipSemgrep   # selectively skip parts
```

What it does:

1. **Semgrep** - offline wheel install into the current Python (needs Python
   3.10-3.15 on PATH), then verifies `semgrep --version`. Rules stay in the
   repo at `tools\semgrep\rules`.
2. **Sublime** - unpacks portable build to `%LOCALAPPDATA%\Programs\SublimeText`.

## Quick usage

Semgrep (fully offline):

```powershell
semgrep --config "$PSScriptRoot\tools\semgrep\rules\python" path\to\code
```

Sublime: run `%LOCALAPPDATA%\Programs\SublimeText\sublime_text.exe`.

## License notes

- semgrep rules are licensed for use with Semgrep (see `tools/semgrep/rules/LICENSE`).
- Sublime is freemium desktop software, standard terms apply.
