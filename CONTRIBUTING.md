# Contributing to Orca Scribe

Thanks for contributing to Orca Scribe.

## Workflow

1. Fork the repository and branch from `main`.
2. Make a focused change (one concern per pull request).
3. Edit shared skills in `.agents/skills/` as the canonical source, then mirror them to `.claude/skills/`:

```powershell
.\scripts\sync-skills.ps1
```

```sh
./scripts/sync-skills.sh
```

4. Run the parity check before pushing (also enforced by CI in `.github/workflows/skill-hygiene.yml`):

```powershell
.\scripts\sync-skills.ps1 -Check
```

```sh
./scripts/sync-skills.sh --check
```

5. Open a pull request describing what changed and which agent client(s) you tested.

## Skill and repository standards

- **Valid frontmatter:** Every `SKILL.md` must start with YAML frontmatter containing a `name` matching its parent directory and a non-empty `description`.
- **English repository files:** Keep skills, templates, scripts, and documentation in English so all AI clients parse them consistently (users can still prompt in any language).
- **No fabricated claims or metadata:** Skills must preserve the repository's strict anti-fabrication rules for citations, numbers, venue guidelines, and reviewer responses.
- **Third-party boundaries:** Leave `integrations/codex/academic-research-suite/` untouched unless syncing an upstream update with matching `THIRD_PARTY_NOTICES.md` attribution (CC BY-NC 4.0).
- **Privacy:** Never commit personal manuscripts, notes, or journals (`papers/`, `research/`, `journal/`).

## Commits

Use [Conventional Commits](https://www.conventionalcommits.org/): `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`.

## Issues

Search existing issues first. When reporting a bug or skill issue, include your agent client (OpenCode, Antigravity, Codex, Gemini CLI, Claude Code, or Orca) and OS.
