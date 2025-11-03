<!-- .github/copilot-instructions.md
     Purpose: provide short, actionable guidance for AI coding agents working in this repository.
-->

# Copilot / AI agent instructions — azure-lab

Summary
- This repository currently contains only a minimal README (`README.md`) and a license (`LICENSE.md`).
- There is no source code, build, or CI configuration present in the repo root at the time this file was created.

How to get started (first actions)
- Read `README.md` and `LICENSE.md` (they are the only repo files now).
- Run a repository scan for common project folders before making changes: look for `src/`, `infra/`, `templates/`, `scripts/`, `docs/`, `.github/`, `azure-pipelines.yml`, `main.tf`, `*.bicep`, `package.json`, `pyproject.toml`.
- If no relevant files are present (as in this repo), ask the human owner a clarifying question before creating new high-level structure.

What the agent should assume and avoid
- Assume: this is an empty/placeholder repo named “azure-lab”. No implicit build/test conventions can be inferred.
- Do NOT add or modify production infrastructure or IaC files without explicit instructions from the repo owner.

When you find code or infra later (examples to follow)
- If you see `*.bicep` or `*.json` ARM templates, treat them as IaC: keep changes idempotent, small, and include parameter files or notes for deployment.
- If you see `main.tf` or `*.tf` files, assume Terraform patterns and do not reformat or migrate state without the owner's approval.
- If you see `package.json`, `pyproject.toml`, `go.mod`, or similar language manifests, prefer using the project’s declared tooling for builds/tests.

Editing and merge rules (project-specific)
- If `.github/copilot-instructions.md` already exists, preserve any sections inside comments or flagged with `DO NOT EDIT` and append new entries under a new heading.
- Keep edits concise (20–50 lines). Add references to specific files you touched and a brief reasoning line for each change.

Examples and snippets (how to reference files in suggestions)
- Good: "I will add an `infra/README.md` describing expected IaC layout because no infra files were found in the repo root. Confirm before creating." — this documents intent and asks for approval.
- Bad: "I will scaffold an Azure deployment pipeline and push credentials." — do not perform privileged actions or create secrets.

Verification checklist (what to show back to the maintainer)
- List of files the agent inspected.
- Any files created or modified (path + 1-line purpose).
- One-line summary explaining why each change is safe and what the human should review.

When in doubt
- Ask targeted, minimal questions: e.g., "Do you want me to scaffold an `infra/` folder for Bicep or Terraform?", or "What language/runtime should I scaffold (Python, Node, .NET)?"

Contact
- If the repository owner has additional preferences, include them in the repo root (for example, `.github/AGENTS.md`) so agents can read them automatically.

-- end of file
