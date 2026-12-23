---
name: zed-learn
description: Persist reusable behaviors from the current conversation into Zed instructions (AGENTS.md) or skills. Use when the user runs /zed-learn, asks to remember a correction, or wants a repeated workflow turned into a skill or rule. Proposes the full text for review before changing anything.
disable-model-invocation: true
---

# Learn

Turn recent corrections, constraints, and successful workflows into durable Zed instructions or skills.

Zed stores reusable behavior in two places:

| Kind | Where it lives | Use for |
|------|----------------|---------|
| Instructions | project `AGENTS.md` (first match wins: `.rules`, `.cursorrules`, `.github/copilot-instructions.md`, `AGENT.md`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`) or personal `~/.config/zed/AGENTS.md` | Always-on constraints, conventions, tone, invariants |
| Skill | `<worktree>/.agents/skills/<name>/SKILL.md` or `~/.agents/skills/<name>/SKILL.md` | Multi-step, on-demand workflows and cheatsheets |

Do not modify any instruction or skill file until the user approves the proposal in Step 5.

## 1. Identify what to learn

- Re-read recent user messages for explicit signals: "no", "instead", "that failed", "always", "never", "don't".
- Compare the failed attempt with the successful resolution; isolate the pivotal change.
- If nothing reusable was revealed, say so and stop.

## 2. Root cause and scope

- Name the underlying issue, not the surface symptom.
- Decide whether it is universal (personal instructions / global skill) or project-specific (project `AGENTS.md` / project-local skill).

## 3. Classify

- **Instructions**: a hard constraint or invariant that must hold on every turn.
- **Skill**: a step sequence, flag combination, or cheatsheet the agent should load when a task matches.

## 4. Create vs update

- Prefer updating an existing entry that failed, is stale, or missed an edge case.
- Follow the format from the built-in `create-skill` skill: `name` is lowercase-hyphenated and matches the folder; `description` <= 1024 chars and names trigger conditions; body under 500 lines with detail in `references/`.
- If the target would exceed its budget (500-line body, 50KB skill catalog, or an already-bloated `AGENTS.md`), condense or split into a new scoped skill instead of appending.

## 5. Proposal (required before any edit)

1. Read the current targets: the project `AGENTS.md`, personal `~/.config/zed/AGENTS.md` if relevant, and any affected `SKILL.md`.
2. Write `.agents/learning_proposal.md` in the worktree containing:
   - classification (instructions vs skill) and rationale
   - target path (global vs project-local)
   - the full final text of every rule that changes, with one line on why, never a diff
3. Summarize in chat and ask the user to approve, edit, or reject.

Editing a `SKILL.md` requires explicit user authorization in Zed - treat approval here as that authorization.

## 6. Apply (only after approval)

- Apply exactly the approved text; no unrelated cleanups.
- Mark the proposal applied (or delete it).
- Report the files changed and any follow-up the user should know.
