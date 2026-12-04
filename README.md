<div align="center">
  <img src="assets/orca-scribe-logo.png" alt="Orca Scribe logo: an orca with a journal and pen" width="160">
  <h1>Orca Scribe</h1>
  <p><strong>Plan the research. Write the paper. Shape it for the journal.</strong></p>
  <p>A reusable research and academic-writing skill kit for Orca-compatible agents.</p>
  <p>
    <img src="https://img.shields.io/badge/type-agent%20skills-7257d5?style=for-the-badge" alt="Agent skills">
    <img src="https://img.shields.io/badge/output-Markdown-2563eb?style=for-the-badge&logo=markdown" alt="Markdown output">
    <img src="https://img.shields.io/badge/workflow-research%20to%20paper-159957?style=for-the-badge" alt="Research-to-paper workflow">
  </p>
  <p>
    <a href="#quick-start">Quick start</a> ·
    <a href="#included-skills">Skills</a> ·
    <a href="#ready-to-use-prompts">Prompts</a> ·
    <a href="#journal-profile">Journal profile</a> ·
    <a href="#privacy">Privacy</a>
  </p>
</div>

---

Orca Scribe is a small toolkit for turning research notes and drafts into structured academic papers. Clone it once, open it in Orca, and ask an agent to plan a paper, improve a section, format a manuscript, or keep a research journal.

> Orca and a compatible AI agent must be installed separately. The skills help with writing and formatting; the researcher remains responsible for the sources, methods, results, and final manuscript.

## Included skills

| Skill | Use it for |
| --- | --- |
| [`academic-research-suite`](.agents/skills/academic-research-suite/SKILL.md) | Research planning, literature and systematic reviews, paper drafting, citation checks, peer review, revision, and research-to-paper workflows. |
| [`research-paper-writing`](.agents/skills/research-paper-writing/SKILL.md) | Drafting and revising paper sections, improving argument flow, checking evidence for claims, and reviewer-style self-review. Its examples focus on ML/CV/NLP papers. |
| [`journal-formatting`](.agents/skills/journal-formatting/SKILL.md) | Applying a target journal's section order, layout, citation style, bibliography rules, figure placement, and submission requirements. |
| [`orca-scribe`](.agents/skills/orca-scribe/SKILL.md) | Keeping concise daily research or work notes from the current conversation. |

> **License note:** The bundled Academic Research Suite is licensed CC BY-NC 4.0, which permits noncommercial use only. The research-paper-writing skill is MIT-licensed. This is a mixed-license bundle; see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) before reusing or redistributing components.

The bundled [`academic-research-skills-codex`](https://github.com/Imbad0202/academic-research-skills-codex) package is the Codex-native sibling of [Academic Research Skills](https://github.com/Imbad0202/academic-research-skills), which targets Claude Code. The separate [`Research-Paper-Writing-Skills`](https://github.com/Master-cai/Research-Paper-Writing-Skills) skill adds section-level writing guides and examples. The journal-formatting skill is local and uses an editable profile instead of assuming every journal follows the same rules.

## Workflow

```text
Research notes and sources
          ↓
Plan the research question, paper structure, and evidence
          ↓
Draft and revise sections
          ↓
Apply the target journal's layout and reference style
          ↓
Review the manuscript and resolve missing items
```

Use one stage at a time, or ask the agent to guide you through the full workflow. Provide the research materials and target venue when you have them; the agent should flag missing evidence rather than invent it.

## Quick start

### Requirements

- Orca installed and running.
- A compatible agent configured in Orca that can load project skills.

### Set up

1. Clone the repository:

   ```sh
   git clone https://github.com/Hytam-Tech/orca-scribe.git
   ```

2. Open the cloned `orca-scribe` folder in Orca.
3. The skills are in `.agents/skills/`. If your agent loads project-local skills, they are ready to use. Otherwise, copy the skill folders into the skills directory configured for your agent.
4. Edit [`templates/journal-profile.md`](templates/journal-profile.md) with the journal's requirements, or provide its official author-guidelines page in your prompt.
5. Ask for one of the tasks below and review the draft and references before submission.

## Ready-to-use prompts

### Plan a paper

```text
Use $academic-research-suite to help plan a paper about [topic]. My field is [field], target journal is [journal], and current materials are [notes/data/sources]. Start with a research question, paper outline, and missing-evidence list. Stop before drafting the full paper.
```

### Improve a section

```text
Use $research-paper-writing to revise the [Introduction/Abstract/Methods] in papers/my-paper/draft.md. Preserve my scientific meaning, improve the argument flow, and flag claims that need evidence instead of adding unsupported claims.
```

### Check citations and references

```text
Use $academic-research-suite with ars-citation-check to check the in-text citations and reference list in papers/my-paper/draft.md against the sources I provide. Do not invent missing metadata; report anything you cannot verify.
```

### Format for a journal

```text
Use $journal-formatting to prepare papers/my-paper/draft.md for [journal]. Follow templates/journal-profile.md and the journal's current official author guidelines. Save a formatted copy, keep the original unchanged, and list any missing requirements or reference metadata.
```

### Keep a research log

```text
Use $orca-scribe to add today's research progress, decisions, blockers, and next steps to the daily journal. Use only facts from this conversation and preserve existing notes.
```

## Journal profile

Edit [`templates/journal-profile.md`](templates/journal-profile.md) to set the target venue and your preferred manuscript layout. It covers article type, section order, page setup, abstract and keyword limits, figure and table placement, citation style, bibliography ordering, and required declarations.

You can leave fields blank and ask the agent to identify what is missing. For current journal requirements, use the official author-guidelines page or provide the journal's template. The skill must not guess venue rules or fabricate reference details.

## Files and privacy

The recommended working folders are:

```text
papers/<project>/     Drafts and formatted copies
research/<project>/   Notes, source matrices, and project materials
journal/YYYY/MM/      Daily work or research logs
```

`papers/`, `research/`, and `journal/` are ignored by Git by default so manuscripts and notes are not pushed accidentally. Review your Git settings before adding private material to any remote repository.

## Repository contents

| Path | Purpose |
| --- | --- |
| `.agents/skills/research-paper-writing/` | Upstream writing skill and its section guides and examples |
| `.agents/skills/academic-research-suite/` | Research-to-paper suite and its Codex workflow adapter |
| `.agents/skills/journal-formatting/` | Local skill for journal-specific manuscript formatting |
| `.agents/skills/orca-scribe/` | Local daily research and work journal skill |
| `templates/journal-profile.md` | Editable venue, layout, citation, and bibliography preferences |
| `templates/daily.md` | Daily journal entry format |
| `THIRD_PARTY_NOTICES.md` | Source attribution and license details |
