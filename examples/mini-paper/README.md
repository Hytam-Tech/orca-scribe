# Mini Paper Sandbox

A small sample manuscript with intentional issues so you can test Orca Scribe skills in under a minute.

## Intentional issues inside `draft.md`

- **AI-sounding clichés**: phrases like *delve into*, *tapestry*, and *pivotal landscape* in the Introduction.
- **Undefined acronym**: `MRL` is used without expansion on first use.
- **Cross-section number mismatch**: Abstract reports `84.2%` accuracy while Results reports `82.4%`.
- **Orphan citation**: `[@orphan2024]` is not present in `references.bib`.

## Try these prompts

- **Paraphrase & remove AI clichés:**
  `Use the academic-paraphrasing skill to rewrite the Introduction in examples/mini-paper/draft.md. Remove AI-sounding clichés while preserving the exact scientific meaning, domain terms, and citations.`
- **Run a pre-submission audit:**
  `Use the pre-submission-audit skill to check examples/mini-paper/draft.md against examples/mini-paper/references.bib and templates/profiles/ieee.md. Report blockers and warnings without editing the file.`
- **Draft a reviewer rebuttal:**
  `Use the reviewer-rebuttal skill to draft a response to this comment on examples/mini-paper/draft.md: "R1.1: Clarify why accuracy in the Abstract differs from Section 3, and expand MRL on first use."`
- **Export to Word (.docx) for Orca preview:**
  - PowerShell: `.\scripts\export-manuscript.ps1 -InputFile .\examples\mini-paper\draft.md -Bibliography .\examples\mini-paper\references.bib`
  - Shell: `./scripts/export-manuscript.sh examples/mini-paper/draft.md --bib examples/mini-paper/references.bib`
