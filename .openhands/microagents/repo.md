# OpenHands Repo Workflow Rules

## Single-Repo Scope

Work strictly on **one** GitHub Issue in `einfachIT/epic-server-config` at a time. Never modify, commit, branch, or push code to `einfachIT/ansible-collection-infra`, `einfachIT/ansible-collection-epic`, or any other repository.

## Read-Only Reference

If you need to inspect roles, defaults, playbooks, or schemas in `einfachIT/ansible-collection-infra` (`einfachit.hpc`) or `einfachIT/ansible-collection-epic` (`einfachit.epic`), clone them read-only into `/tmp/ref-repos/` (never inside `/workspace`) or inspect via `gh api`.

## Cross-Repo Dependency Rule

If resolving an issue here requires changes in `einfachIT/ansible-collection-infra` or `einfachIT/ansible-collection-epic`, do **not** modify their code. Instead, run:

```
gh issue create --repo einfachIT/<TARGET-REPO> --title "..." --body "..."
```

using `$GITHUB_TOKEN` with full technical details, and link that new issue URL in your Pull Request here.

## Ansible & Molecule Guardrails

- **Never** touch `secrets_*.yml` without `ansible-vault`.
- Always run the following before opening a Pull Request:
  - `ansible-lint`
  - `ansible-playbook --syntax-check`
  - Molecule (`verify.yml`) via `DOCKER_HOST`
