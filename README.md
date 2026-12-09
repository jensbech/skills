My public skills.

| Skill | What it's for |
|---|---|
| [thorough-report](skills/thorough-report/SKILL.md) | A researched, designed PDF report on any subject, in any language, from an 8–15 page briefing to a 150-page handbook. Parallel subagents research, write and review; every source is re-fetched and compared with the claim it backs. Needs Node (the setup script installs Playwright with Chromium) and poppler. |
| [lean-docs](skills/lean-docs/SKILL.md) | Rewrites or writes READMEs and technical explanations in English or Norwegian: cuts what the repo already says, checks every claim against the code, then removes AI-writing tells. Leaves lean text alone. |

Install: `make install` symlinks every skill into `~/.claude/skills` (set `SKILLS_DIR` to change it). `make list` shows what is installed. As Claude Code plugins: `/plugin marketplace add jensbech/skills`, then `/plugin install report-skills@pers-skills` or `docs-skills@pers-skills`.
