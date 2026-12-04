# Orca Scribe

Orca Scribe helps turn your work sessions into short, useful daily journal entries. It includes an agent skill and a journal template. It does not install Orca or an AI agent for you.

## How it works

```text
Install Orca → clone this repo → open it in Orca → ask for a journal → review the saved entry
```

## Get started

1. Install Orca and set up an AI agent supported by your Orca installation.
2. Clone this repository:

   ```sh
   git clone https://github.com/Hytam-Tech/orca-scribe.git
   ```

3. Open the cloned `orca-scribe` folder in Orca.
4. Ask your agent to create or update a journal using one of the prompts below.
5. Review the entry at `journal/YYYY/MM/YYYY-MM-DD.md`.

The skill is stored in `.agents/skills/orca-scribe/`. If your agent does not load project-local skills from `.agents/skills/`, copy that folder into the skills directory configured for your agent.

## Prompts

Create an entry from the current work session:

> Create today's work journal from this conversation. Use the repository template, save it to the correct date path, and include only confirmed work, decisions, blockers, and next steps.

Add newly completed work to today's existing entry:

> Update today's journal with what we just completed. Preserve existing notes, merge details under the right headings, and avoid duplicates.

Create an entry for a specific date:

> Create a work journal for YYYY-MM-DD from this conversation. Leave unknown sections empty instead of guessing.

## Journal files and privacy

Journal entries are written under `journal/`. That directory is ignored by Git by default, so private work notes are not committed accidentally. If you want to sync journal entries, use a private repository and review the notes before committing them.

The daily template is `templates/daily.md`. Its section headings are currently in Indonesian; edit the template to use another language.

## What's included

- `.agents/skills/orca-scribe/SKILL.md` — instructions for creating and updating entries
- `templates/daily.md` — the daily journal format
