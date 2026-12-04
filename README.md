<div align="center">
  <img src="assets/orca-scribe-logo.png" alt="Orca Scribe logo: an orca with a journal and pen" width="160">
  <h1>Orca Scribe</h1>
  <p><strong>Plan the research. Write the paper. Shape it for the journal.</strong></p>
  <p>Portable academic-writing skills for Codex, Gemini CLI, and Claude Code.</p>
  <p>
    <img src="https://img.shields.io/badge/agent%20skills-portable-7257d5?style=for-the-badge" alt="Portable agent skills">
    <img src="https://img.shields.io/badge/output-Markdown-2563eb?style=for-the-badge&logo=markdown" alt="Markdown output">
    <img src="https://img.shields.io/badge/workflow-research%20to%20paper-159957?style=for-the-badge" alt="Research-to-paper workflow">
  </p>
  <p>
    <a href="#supported-agents">Supported agents</a> ·
    <a href="#included-skills">Skills</a> ·
    <a href="#quick-start">Quick start</a> ·
    <a href="#prompts">Prompts</a> ·
    <a href="#journal-profile">Journal profile</a>
  </p>
</div>

---

Orca Scribe is a reusable research and writing kit. Clone it once, open the repository in a supported agent, and ask for help planning a paper, improving a section, checking references, or applying a journal's format.

> Skills provide workflows and writing guidance. The AI model and available tools come from the agent you run. You remain responsible for the sources, methods, results, and final manuscript.

## Supported agents

The shared skills use the open Agent Skills format, with project-level folders recognized by these clients:

| Agent client | Skill folder in this repo | Setup |
| --- | --- | --- |
| Codex | `.agents/skills/` | Open the repository as the project. Skills are available from the project folder. [Codex skill docs](https://developers.openai.com/api/reference/cli) |
| Gemini CLI | `.agents/skills/` | Open this folder as a trusted workspace, then run `/skills list`. Gemini CLI supports `.agents/skills/` as an alias. [Gemini CLI docs](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/using-agent-skills.md) |
| Claude Code | `.claude/skills/` | Start Claude Code from the repository. The shared skills are included in Claude's project-level folder. [Claude Code skills docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview) |

These instructions target **Codex, Gemini CLI, and Claude Code**. Browser chat products do not automatically load project-local skill folders from a Git clone.

## Included skills

| Skill | What it helps with | Availability |
| --- | --- | --- |
| `research-paper-writing` | Paper outlines and sections, paragraph flow, claim-evidence alignment, and reviewer-style self-review. Its examples focus on ML/CV/NLP papers. | Codex, Gemini CLI, Claude Code |
| `journal-formatting` | Journal-specific section order, page layout, figures and tables, citation style, bibliography, and submission requirements. | Codex, Gemini CLI, Claude Code |
| `orca-scribe` | Daily research or work notes from the current conversation. | Codex, Gemini CLI, Claude Code |
| `academic-research-suite` | Research planning, literature reviews, citation checks, paper review, revision, and full research-to-paper workflows. | Optional Codex-only integration |

The first three skills are included in both Codex/Gemini and Claude Code project folders. The full Academic Research Suite is Codex-specific and is kept under `integrations/codex/` so Gemini and Claude do not load a Codex adapter by mistake.

## Quick start

### 1. Clone the kit

```sh
git clone https://github.com/Hytam-Tech/orca-scribe.git
cd orca-scribe
```

### 2. Start your agent from the repository folder

- **Codex:** project skills are in `.agents/skills/`.
- **Gemini CLI:** project skills are in `.agents/skills/`. If asked, trust the workspace, then check with `/skills list`. Use `/skills reload` after changing files in a running session.
- **Claude Code:** project skills are in `.claude/skills/`.

### 3. Set the target journal

Edit [`templates/journal-profile.md`](templates/journal-profile.md), or provide the journal's official author guidelines in your prompt.

### 4. Ask for the task

Use one of the prompts below. The skills can work in English or the language you request; specify the language of the manuscript and the target audience.

## Prompts

### Plan and draft a paper

```text
Use the research-paper-writing skill to help plan a paper about [topic]. My field is [field], my target journal is [journal], and my current materials are [notes/data/sources]. Start with the research question, outline, and missing-evidence list. Stop before drafting the full paper.
```

### Improve a section

```text
Use the research-paper-writing skill to revise the [Introduction/Abstract/Methods] in papers/my-paper/draft.md. Preserve my scientific meaning, improve the argument flow, and flag claims that need evidence instead of adding unsupported claims.
```

### Apply journal formatting

```text
Use the journal-formatting skill to prepare papers/my-paper/draft.md for [journal]. Follow templates/journal-profile.md and the journal's current official guidelines. Save a formatted copy, keep the original unchanged, and report missing requirements or reference details.
```

### Keep a research log

```text
Use the orca-scribe skill to add today's research progress, decisions, blockers, and next steps to the daily journal. Use only facts from this conversation and preserve existing notes.
```

### Use the full research suite in Codex

The optional suite is stored outside auto-discovery because it is Codex-specific. From the repository root, copy it into the Codex skills folder:

```powershell
Copy-Item -Recurse integrations/codex/academic-research-suite .agents/skills/
```

```sh
cp -R integrations/codex/academic-research-suite .agents/skills/
```

Start a new Codex session, then ask:

```text
Use $academic-research-suite to plan a paper on [topic]. Identify the research question, evidence needed, outline, citation style, and next checkpoint. Stop after the plan.
```

## Journal profile

Edit [`templates/journal-profile.md`](templates/journal-profile.md) for a journal, conference, or department. It covers article type, section order, page setup, abstract and keyword limits, figure and table placement, citation style, reference ordering, and required declarations.

The `journal-formatting` skill treats the profile and official author guidelines as the source of truth. It does not guess venue rules or invent reference details. When a current rule is missing, the skill asks for the guidelines or identifies the gap.

## Privacy

The recommended `papers/`, `research/`, and `journal/` working folders are ignored by Git so manuscripts and notes are not pushed accidentally. Review your Git settings before adding private material to any remote repository.

## Licenses and attribution

This kit contains components with different licenses. The Academic Research Suite is CC BY-NC 4.0 and may be used only for noncommercial purposes. The research-paper-writing skill is MIT-licensed. See [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for component paths, source revisions, and attribution.

## Repository map

| Path | Purpose |
| --- | --- |
| `.agents/skills/` | Shared skills for Codex and Gemini CLI |
| `.claude/skills/` | The same portable skills for Claude Code |
| `integrations/codex/academic-research-suite/` | Optional Codex-only full research suite |
| `templates/journal-profile.md` | Editable journal layout and citation profile |
| `templates/daily.md` | Daily journal entry format |
| `THIRD_PARTY_NOTICES.md` | License and source attributions |
