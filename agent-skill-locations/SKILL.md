---
name: agent-skill-locations
description: Where Zed Agent and Claude Agent load skills and instructions from, and how Zed skills are shared with Claude Agent. Use whenever the user mentions Zed skills, Claude skills, SKILL.md, AGENTS.md or CLAUDE.md locations, asks to copy, link, add or move a skill, or says a skill does not show up in an agent.
---

# Skill and instruction locations

|                         | Zed Agent                                   | Claude Agent (in Zed)            |
|-------------------------|---------------------------------------------|----------------------------------|
| Skills, global          | `~/.agents/skills/<name>/SKILL.md`          | `~/.claude/skills/<name>/SKILL.md` |
| Skills, project         | `<worktree>/.agents/skills/` (trusted worktree only) | `<worktree>/.claude/skills/` |
| Instructions, personal  | `~/.config/zed/AGENTS.md`                   | `~/.claude/CLAUDE.md`            |
| Instructions, project   | first match of `.rules`, `.cursorrules`, ..., `AGENTS.md`, `CLAUDE.md` | `CLAUDE.md` |

Each agent reads only its own column.

## How skills are shared

- "Zed skills" means `~/.agents/skills/`. It is the single source of truth (a git repo);
  edit skills there only.
- Claude Agent sees them through one link per skill:
  `~/.claude/skills/<name> -> ~/.agents/skills/<name>`.
- A new Zed skill needs its own link:
  `ln -s ~/.agents/skills/<name> ~/.claude/skills/<name>`.
- Leave `~/.claude/skills/synced/` alone; it holds skills synced from claude.ai.
- Zed loads only direct children of a skills folder; no nesting.
- Claude Agent threads in Zed do not list skills in the `/` menu; ask for a skill by name.
