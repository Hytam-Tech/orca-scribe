# Third-Party Notices

## Research Paper Writing Skills

- Source: [Master-cai/Research-Paper-Writing-Skills](https://github.com/Master-cai/Research-Paper-Writing-Skills)
- Included paths: `.agents/skills/research-paper-writing/` for Codex/Gemini CLI and `.claude/skills/research-paper-writing/` for Claude Code.
- Upstream revision: `77e7c2c1ba06f7d71844873147665437a03aac1b`
- License: MIT; see `.agents/skills/research-paper-writing/LICENSE`.
- Attribution: The upstream project credits Prof. Peng Sida's open study notes and the original [pengsida/learning_research](https://github.com/pengsida/learning_research) repository as the source of most writing methodology. The upstream author's contribution is organization, adaptation, and skill packaging.

The bundled files are kept with their upstream skill structure and license. This repository does not claim authorship of that material.

## Academic Research Skills (Codex)

- Source package: [Imbad0202/academic-research-skills-codex](https://github.com/Imbad0202/academic-research-skills-codex)
- Included path: `integrations/codex/academic-research-suite/` (Codex adapter and vendored workflow source); `.agents/skills/research-workflows-lite/` routes to the workflow source without copying its contents.
- Codex adapter revision: `d300ddcccb3d0de6ea76c27b41b1c3da775e3d4b` (`3.24.5+codex.1`)
- Academic Research Skills source revision: `74453f859a4625954e5d2a7dd30c5d716842d060` (`v3.24.5`), recorded in the bundled `manifest.json`.
- License: Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0); see `integrations/codex/academic-research-suite/LICENSE`.
- Attribution: Academic Research Skills is by Cheng-I Wu (Imbad0202). The Codex repository is a separate Codex-native distribution of the upstream research suite. Its manifest also records bundled material from `Imbad0202/experiment-agent` at `e291e7dc7ca268b2de7e1a9cf23bc2eef5dc0651`.

The vendored Academic Research Suite source stays outside agent skill-discovery folders under its original license; the prompt-only router points to it without duplicating its files. Its CC BY-NC terms restrict use of that component to noncommercial purposes; they do not grant commercial-use rights. Review the bundled license before using or redistributing that component.
