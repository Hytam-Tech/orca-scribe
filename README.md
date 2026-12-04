<div align="center">
  <img src="assets/orca-scribe-logo.jpg" alt="Orca Scribe logo: an orca with a journal and pen" width="260">
  <h1>Orca Scribe</h1>
  <p><strong>Capture the work. Keep the context.</strong></p>
  <p>A lightweight journal skill for turning Orca work sessions into clear, dated Markdown notes.</p>
  <p>
    <img src="https://img.shields.io/badge/type-agent%20skill-7257d5?style=for-the-badge" alt="Agent skill">
    <img src="https://img.shields.io/badge/format-Markdown-2563eb?style=for-the-badge&logo=markdown" alt="Markdown format">
    <img src="https://img.shields.io/badge/output-Markdown%20files-159957?style=for-the-badge" alt="Markdown file output">
  </p>
  <p>
    <a href="#quick-start">Quick start</a> ·
    <a href="#workflow">Workflow</a> ·
    <a href="#ready-to-use-prompts">Prompts</a> ·
    <a href="#privacy">Privacy</a>
  </p>
</div>

---

Orca Scribe helps you turn the work you just did into a useful journal entry. Ask your agent to record the session, and it creates or updates a dated Markdown file using the included template.

> Orca Scribe is a skill and template, not an Orca installer. You need Orca and a supported AI agent set up first.

## What it does

- Creates a daily journal from the current conversation and available project context.
- Updates an existing entry while preserving notes and avoiding duplicates.
- Uses the requested date, or the current local date when none is given.
- Keeps entries concise and factual; missing details are left blank instead of guessed.
- Saves ordinary Markdown files in your workspace.

## Workflow

```text
Work in Orca → ask for a journal → Orca Scribe uses the conversation and template
             → review the dated Markdown entry
```

## Quick start

### Requirements

- Orca installed and running.
- An AI agent configured in Orca that can use repository skills.

### Set up

1. Clone this repository:

   ```sh
   git clone https://github.com/Hytam-Tech/orca-scribe.git
   ```

2. Open the cloned `orca-scribe` folder in Orca.
3. The skill is located at `.agents/skills/orca-scribe/`. If your agent loads project-local skills from `.agents/skills/`, it can use the skill from this repository. Otherwise, copy that folder to the skill directory configured for your agent.
4. Ask your agent to create or update a journal. You can start with a prompt below.
5. Review the result in `journal/YYYY/MM/YYYY-MM-DD.md`.

## Ready-to-use prompts

### Create today's entry

```text
Create today's work journal from this conversation. Use the repository template and save it to the correct date path. Include only confirmed work, decisions, blockers, and next steps.
```

### Update today's entry

```text
Update today's journal with what we just completed. Preserve existing notes, merge details under the right headings, and avoid duplicates.
```

### Write an entry for another date

```text
Create a work journal for YYYY-MM-DD from this conversation. Leave unknown sections empty instead of guessing.
```

## Journal format

Entries use this folder structure:

```text
journal/
└── YYYY/
    └── MM/
        └── YYYY-MM-DD.md
```

The default template is [`templates/daily.md`](templates/daily.md). It has sections for focus, completed work, notes and decisions, blockers, and next steps. Its headings are currently in Indonesian; edit the template to use another language or your own sections.

## Privacy

The `/journal/` directory is ignored by Git by default, so work notes are not committed accidentally. Keep sensitive notes in a private workspace. If you want to version or sync journal entries, use a private repository and review your Git ignore settings first.

## Repository contents

| Path | Purpose |
| --- | --- |
| `.agents/skills/orca-scribe/SKILL.md` | Instructions for creating and updating journal entries |
| `templates/daily.md` | Default daily journal template |
| `.gitignore` | Keeps generated journal entries out of Git by default |
