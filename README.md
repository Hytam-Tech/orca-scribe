<div align="center">
  <img src="assets/orca-scribe-logo.png" alt="Orca Scribe logo: an orca with a journal and pen" width="128">
  <h1>Orca Scribe</h1>
  <p><strong>Plan the research. Write the manuscript. Shape it for submission.</strong></p>
  <p>Use with OpenCode, Google Antigravity, Codex, Gemini CLI, Claude Code, or any compatible CLI, directly or through Orca.</p>
  <p>
    <img src="https://img.shields.io/badge/purpose-research%20writing-343434?style=for-the-badge&labelColor=1f1f1f" alt="Research writing kit">
    <img src="https://img.shields.io/badge/agents-5%20CLI%20clients-555555?style=for-the-badge&labelColor=1f1f1f" alt="Works with OpenCode, Codex, Gemini CLI, Google Antigravity, and Claude Code">
    <img src="https://img.shields.io/badge/workspace-Orca%20%7C%20any%20CLI-424242?style=for-the-badge&labelColor=1f1f1f" alt="Orca can launch any CLI agent">
  </p>
  <p>
    <img src="https://img.shields.io/badge/output-MD%20%C2%B7%20DOCX%20%C2%B7%20PDF%20%C2%B7%20LaTeX-666666?style=for-the-badge&logo=markdown&logoColor=white&labelColor=1f1f1f" alt="Markdown, DOCX, PDF, and LaTeX output">
    <img src="https://img.shields.io/badge/workflow-research%20to%20submission-383838?style=for-the-badge&labelColor=1f1f1f" alt="Research-to-submission workflow">
    <a href="https://github.com/Hytam-Tech/orca-scribe/actions/workflows/skill-hygiene.yml"><img src="https://img.shields.io/github/actions/workflow/status/Hytam-Tech/orca-scribe/skill-hygiene.yml?branch=main&label=skill%20hygiene&style=for-the-badge&labelColor=1f1f1f" alt="Skill Hygiene CI status"></a>
  </p>
  <p>
    <a href="#research-to-submission-workflow">Workflow</a> ·
    <a href="#supported-agents">Supported agents</a> ·
    <a href="#included-skills">Skills</a> ·
    <a href="#using-orca">Using Orca</a> ·
    <a href="#quick-start">Quick start</a> ·
    <a href="#prompts">Prompts</a> ·
    <a href="#journal-profile">Profiles</a> ·
    <a href="#export-and-helper-scripts">Export</a>
  </p>
</div>

---

Orca Scribe is a reusable research and academic writing kit for **journal papers, conference papers, theses/dissertations, and course papers**, in English or any language you prompt in. Clone it once, open the repository in a supported agent (or launch one through Orca), and move from literature synthesis to a submission-ready manuscript.

> Skills provide workflows and writing guidance. The AI model and available tools come from the agent you run. You remain responsible for the sources, methods, results, and final manuscript.

## Preview

<div align="center">
  <img src="assets/orca-scribe-demo.gif" alt="Orca Scribe demo preview" width="100%">
</div>

## Research-to-submission workflow

| Stage | Goal | Skills & tools |
| --- | --- | --- |
| **1. Plan & synthesize** | Compare papers, spot gaps, and frame the research question and outline | `literature-matrix`, `research-paper-writing`, `research-workflows-lite` |
| **2. Draft & polish** | Write sections, improve argument flow, paraphrase cleanly, and remove AI clichés | `research-paper-writing`, `academic-paraphrasing` |
| **3. Verify & audit** | Check citation metadata, claim-source support, number consistency, and declarations | `research-source-verification`, `pre-submission-audit` |
| **4. Format & export** | Apply venue/campus rules and export to `.docx`, `.pdf`, or `.tex` (with Orca `.docx` preview) | `journal-formatting`, `templates/profiles/`, `scripts/export-manuscript` |
| **5. Revise & log** | Turn peer-review or advisor comments into point-by-point rebuttals and keep daily logs | `reviewer-rebuttal`, `orca-scribe` |

## Supported agents

The shared skills use the open Agent Skills format. Open the repository directly in any client below, or use Orca as a workspace to launch the CLI you prefer:

| Agent client | Skill folder in this repo | Setup |
| --- | --- | --- |
| OpenCode | `.agents/skills/` and `.claude/skills/` | Open this repository as the project. OpenCode discovers both folders automatically. [OpenCode skills docs](https://opencode.ai/docs/skills/) |
| Google Antigravity | `.agents/skills/` | Open this repository as a workspace. Antigravity discovers project skills from `.agents/skills/`. [Antigravity skills docs](https://antigravity.google/docs/skills) |
| Codex | `.agents/skills/` | Open the repository as the project. Skills are available from the project folder. [Codex CLI docs](https://developers.openai.com/codex/cli) |
| Gemini CLI | `.agents/skills/` | Open this folder as a trusted workspace, then run `/skills list`. [Gemini CLI skills docs](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/using-agent-skills.md) |
| Claude Code | `.claude/skills/` | Start Claude Code from the repository. The shared skills are included in Claude's project-level folder. [Claude Code skills docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview) |

OpenCode automatically discovers project skills in `.agents/skills/` and `.claude/skills/`, so this repository needs no extra OpenCode skill copies or configuration. If a skill is unavailable, check the selected agent's `skill` permission. When both folders contain the same ID, OpenCode selects the `.agents/skills/` definition; this repository keeps those copies identical. See the [OpenCode skills guide](https://opencode.ai/docs/skills/) for discovery and `@skill-id` invocation details.

Orca can launch any CLI agent, so the Orca workflow is not tied to one client. Browser chat products do not automatically load project-local skill folders from a Git clone.

## Included skills

| Skill | Stage | What it helps with |
| --- | --- | --- |
| `literature-matrix` | Plan | Synthesizes multiple papers into a comparison matrix for Related Work and gap analysis. |
| `research-paper-writing` | Plan & Draft | Paper outlines and sections, paragraph flow, claim-evidence alignment, and self-review (examples focus on ML/CV/NLP). |
| `academic-paraphrasing` | Polish | Paraphrases passages cleanly and removes AI-sounding clichés while preserving meaning, domain terms, and citations. |
| `research-source-verification` | Verify | Checks bibliography metadata and whether cited sources support specific manuscript claims. |
| `journal-formatting` | Format | Section order, page layout, figures/tables, citation style, bibliography, and submission requirements. |
| `pre-submission-audit` | Audit | Audits numerical consistency, undefined acronyms, orphan citations, anonymization leaks, and required declarations. |
| `reviewer-rebuttal` | Revise | Converts peer-review, editor, or advisor comments into a point-by-point response letter and revision matrix. |
| `orca-scribe` | Log | Daily research or work notes from the current conversation. |
| `research-workflows-lite` | Suite | Prompt-only route to bundled research/experiment/paper workflows (OpenCode, Gemini CLI, Antigravity; Codex fallback). |
| `academic-research-suite` | Suite | Full research-to-paper workflows (bundled Codex adapter under `integrations/codex/`; upstream plugin for Claude Code). |

The eight general-purpose skills are mirrored in `.agents/skills/` for OpenCode, Antigravity, Codex, and Gemini CLI, and in `.claude/skills/` for OpenCode and Claude Code. `research-workflows-lite` is an additional prompt-only router in `.agents/skills/`; it reads the vendored workflow documents without loading Codex-specific runtime instructions. The full Codex adapter stays under `integrations/codex/`.

## Using Orca

Orca is a desktop workspace for opening this repository and launching CLI agents. It can launch any CLI agent; the selected client reads the skills from its project folder. Install and sign in to the agent and provider separately. See [Orca's supported agents](https://orca.dev/docs/agents/supported) for setup details.

### 1. Install Orca

Download Orca for [Windows, macOS, or Linux](https://orca.dev/download), install it, and launch the app. On first launch, Orca may ask for access to your home directory so it can add repositories. Follow the [official install guide](https://orca.dev/docs/install) for platform-specific details.

### 2. Install and sign in to an agent

Choose one agent client and complete its own installation and sign-in:

| Agent | Installation guide |
| --- | --- |
| Google Antigravity | [Antigravity](https://antigravity.google/) |
| OpenCode | [OpenCode install and setup](https://opencode.ai/docs/) |
| Codex | [Codex CLI](https://developers.openai.com/codex/cli) |
| Gemini CLI | [Gemini CLI installation](https://github.com/google-gemini/gemini-cli/blob/main/docs/get-started/installation.mdx) |
| Claude Code | [Claude Code setup](https://code.claude.com/docs/en/setup) |

Orca launches the installed client from the project workspace. Its permissions are controlled by Orca and the agent, so check **Settings → Agents → Agent Permissions** before starting; choose **Manual** if you want to approve actions as they run.

<details>
<summary><strong>3. Optional: Install the Word Document Viewer plugin</strong></summary>

This plugin is only needed to preview Word documents in Orca. It is not required for the Markdown skills or paper-writing workflow.

1. Update Orca to version **1.4.248 or later**.
2. Open **Settings → Plugins**.
3. Search for **Word Document Viewer**, then select **Install**.
4. Review the plugin access screen and enable it if you want to use it.

The plugin opens `.docx` files as **read-only** pages. It can show page layout, tables, images, tracked changes, and comments, and supports search and zoom. It does not edit or save changes back to a Word document. See the [official plugin page](https://orca.dev/plugins/stablyai/orca-plugins/orca-docx) and [plugin README](https://github.com/stablyai/orca-plugins/blob/main/plugins/docx/README.md).

</details>

## Quick start

### 1. Clone the kit

```sh
git clone https://github.com/Hytam-Tech/orca-scribe.git
cd orca-scribe
```

### 2. Open the repository and start your agent

- **In Orca:** add or open the cloned `orca-scribe` folder, then choose any installed CLI agent from the agent picker.
- **OpenCode:** start it from this folder; use `@orca-scribe`, `@research-paper-writing`, or another skill ID to request a skill.
- **Google Antigravity:** open this folder as a workspace; project skills are in `.agents/skills/`.
- **Codex:** open the repository as the project; skills are in `.agents/skills/`.
- **Gemini CLI:** run it from this folder. If asked, trust the workspace, then check with `/skills list`. Use `/skills reload` after changing files in a running session.
- **Claude Code:** start it from this folder; skills are in `.claude/skills/`.

### 3. Set the target journal or thesis profile

Edit [`templates/journal-profile.md`](templates/journal-profile.md) (start with its 6-field **Quick fill** section), pick a baseline preset from [`templates/profiles/`](templates/profiles/), or paste the official author/campus guidelines directly in your prompt.

### 4. Ask for the task

Use one of the prompts below, or test the kit in 1 minute using [`examples/mini-paper/`](examples/mini-paper/). The skills work in English or any language you request; specify the manuscript language and target audience.

## Prompts

### Plan and draft a paper

```text
Use the research-paper-writing skill to help plan a paper about [topic].
My field is [field], my target journal is [journal], and my current materials
are [notes/data/sources]. Start with the research question, outline, and
missing-evidence list. Stop before drafting the full paper.
```

### Paraphrase and polish academic voice

```text
Use the academic-paraphrasing skill to paraphrase and polish the [section]
in papers/my-paper/draft.md in [English/Indonesian]. Remove AI-sounding clichés
and repetitive transitions while keeping my exact scientific meaning, domain
terms, numbers, and citations. Save a revised copy and keep the original unchanged.
```

### Verify citations and source support

```text
Use the research-source-verification skill to check the citations in
papers/my-paper/draft.md. Verify bibliography metadata and whether each cited
source supports the specific claim. Report evidence locations, mismatches, and
anything you could not verify. Do not edit the manuscript yet.
```

### Apply journal formatting

```text
Use the journal-formatting skill to prepare papers/my-paper/draft.md for
[journal]. Follow templates/journal-profile.md and the journal's current
official guidelines. Save a formatted copy, keep the original unchanged, and
report missing requirements or reference details.
```

<details>
<summary><strong>More workflow prompts (literature matrix, section revision, audit, rebuttal, research log)</strong></summary>

### Build a literature matrix

```text
Use the literature-matrix skill to compare the papers in research/notes/ and
identify candidate research gaps for [topic]. Mark unverified fields clearly
and do not invent paper details.
```

### Improve a section

```text
Use the research-paper-writing skill to revise the [Introduction/Abstract/Methods]
in papers/my-paper/draft.md. Preserve my scientific meaning, improve the argument
flow, and flag claims that need evidence instead of adding unsupported claims.
```

### Run a pre-submission audit

```text
Use the pre-submission-audit skill to check papers/my-paper/draft.md against
templates/journal-profile.md. Report numerical mismatches, undefined acronyms,
orphan citations, anonymization leaks, and missing declarations without editing
the file.
```

### Draft a reviewer rebuttal

```text
Use the reviewer-rebuttal skill to turn these reviewer comments into a
point-by-point response letter and revision matrix for papers/my-paper/draft.md.
Flag any item that needs new experiments or my decision.
```

### Keep a research log

```text
Use the orca-scribe skill to add today's research progress, decisions,
blockers, and next steps to the daily journal in English. Use only facts
from this conversation and preserve existing notes.
```

</details>

<details>
<summary><strong>Academic Research Suite prompts (Codex, OpenCode / Gemini CLI / Antigravity, Claude Code)</strong></summary>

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
Use $academic-research-suite to plan a paper on [topic]. Identify the research
question, evidence needed, outline, citation style, and next checkpoint.
Stop after the plan.
```

### Use the research workflows in OpenCode, Gemini CLI, and Google Antigravity

Open this cloned repository as the project or workspace. The `research-workflows-lite` skill routes requests to the vendored research workflow documents while using only the current agent's available tools. In OpenCode, invoke it as `@research-workflows-lite`; in Gemini CLI, check discovery with `/skills list`; in Antigravity, open the repository as a workspace.

```text
Use the research-workflows-lite skill to plan a paper on [topic]. Read the
relevant workflow, clarify the research question, and return a plan with
evidence needs and open questions. Do not draft the full paper yet.
```

This is a prompt-only route to the vendored workflows, not the full Academic Research Suite runtime adapter. Codex hooks, fixed agent teams, and Codex runtime tooling are not included. If a requested check needs a missing capability, the agent should report it instead of claiming it ran. The vendored suite is CC BY-NC 4.0, so its noncommercial and attribution terms apply.

### Use the full research suite in Claude Code

The upstream Academic Research Skills project provides a native Claude Code plugin. In a Claude Code session, install it with:

```text
/plugin marketplace add Imbad0202/academic-research-skills
/plugin install academic-research-skills
```

Then start a workflow, for example:

```text
/academic-research-skills:ars-plan [topic]
```

This plugin is maintained upstream, separately from this repository's Codex adapter. It is licensed CC BY-NC 4.0; follow its attribution and noncommercial terms. See the [upstream setup guide](https://github.com/Imbad0202/academic-research-skills/blob/main/docs/SETUP.md) and [third-party notices](THIRD_PARTY_NOTICES.md).

</details>

## Journal profile

Edit [`templates/journal-profile.md`](templates/journal-profile.md) for a journal, conference, or department. Start with its 6-field **Quick fill** section and fill detailed sections only as needed.

For faster setup, copy or reference a baseline preset from [`templates/profiles/`](templates/profiles/):

| Preset | Use case |
| --- | --- |
| [`ieee.md`](templates/profiles/ieee.md) | IEEE journals, letters, and conference papers |
| [`apa7.md`](templates/profiles/apa7.md) | APA 7th edition empirical, review, and student papers |
| [`elsevier.md`](templates/profiles/elsevier.md) | Elsevier journals (Highlights, CRediT, Guide for Authors) |
| [`thesis.md`](templates/profiles/thesis.md) | Undergraduate, master's, and doctoral theses in any language |
| [`course-paper.md`](templates/profiles/course-paper.md) | Coursework essays, term papers, and seminar papers |

The `journal-formatting` skill treats the profile and official author guidelines as the source of truth. It does not guess venue rules or invent reference details. When a current rule is missing, the skill asks for the guidelines or identifies the gap.

## Export and helper scripts

### Export manuscripts to DOCX, PDF, or LaTeX

[`scripts/export-manuscript.ps1`](scripts/export-manuscript.ps1) and [`scripts/export-manuscript.sh`](scripts/export-manuscript.sh) convert Markdown drafts via [Pandoc](https://pandoc.org/installing.html) without modifying the source file:

```powershell
.\scripts\export-manuscript.ps1 -InputFile .\papers\my-paper\draft.md -Bibliography .\papers\my-paper\references.bib
```

```sh
./scripts/export-manuscript.sh papers/my-paper/draft.md --bib papers/my-paper/references.bib
```

Pass `--format pdf` or `--format tex` (`-Format pdf` / `-Format tex` in PowerShell), `--csl` for citation styles, or `--reference-doc` for custom Word templates. Exported `.docx` files can be previewed directly inside Orca using the **Word Document Viewer** plugin.

### Sync mirrored skills & CI hygiene

[`scripts/sync-skills.ps1`](scripts/sync-skills.ps1) and [`scripts/sync-skills.sh`](scripts/sync-skills.sh) keep `.agents/skills/` and `.claude/skills/` identical for the eight shared skills:

```powershell
.\scripts\sync-skills.ps1 -Check
```

```sh
./scripts/sync-skills.sh --check
```

[`.github/workflows/skill-hygiene.yml`](.github/workflows/skill-hygiene.yml) runs two-way parity and YAML frontmatter checks automatically on every push and pull request.

### 1-minute sandbox

Test the paraphrasing, pre-submission audit, reviewer rebuttal, and `.docx` export workflow right away using [`examples/mini-paper/`](examples/mini-paper/).

## Privacy

The recommended `papers/`, `research/`, and `journal/` working folders are ignored by Git so manuscripts and notes are not pushed accidentally. Review your Git settings before adding private material to any remote repository.

## Star History

<a href="https://www.star-history.com/?repos=hytam-tech%2Forca-scribe&type=date&legend=top-left">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=hytam-tech/orca-scribe&type=date&theme=dark&legend=bottom-right" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=hytam-tech/orca-scribe&type=date&legend=bottom-right" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=hytam-tech/orca-scribe&type=date&legend=bottom-right" />
 </picture>
</a>

## Licenses and attribution

Created by [Lucians K.](https://github.com/luciaans) for [Hytam Tech](https://hytamtech.web.id).

Original Orca Scribe materials are licensed under the MIT License; see [`LICENSE`](LICENSE). Third-party components retain their own licenses: the Academic Research Suite is CC BY-NC 4.0 and may be used only for noncommercial purposes, while the research-paper-writing skill is MIT-licensed. See [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for component paths, source revisions, and attribution.
