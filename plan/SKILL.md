---
name: plan
description: Create, review, refine or resume a persistent implementation plan in a project. Use for plan mode, explicit implementation planning, or tracking progress against an existing plan across sessions.
---

# Project planning

## Find the task

Use the current worktree root, or the project root outside Git. Look in `.agents/plans/` for an existing task before creating one. Read its plan, linked decisions and relevant current code. If several tasks match and the conversation does not identify one, ask which to use.

Store one task in `.agents/plans/<short-kebab-case-name>/PLAN.md`. Link files relative to the plan. Add `DECISIONS.md` only when design rationale, alternatives or trade-offs would clutter the checklist. Keep a single authoritative copy of each decision.

## Plan mode

- Investigate the existing behavior and constraints. Identify the smallest useful first phase and dependencies. Separate agreed decisions from suggestions. Ask about unresolved choices only when they materially affect the work.
- Start the plan with the objective, status, next step and any blocker. Follow with ordered phases, concrete checkboxes, affected paths and observable completion criteria. Include verification work where useful. Keep the plan easy to scan.
- Show the proposed changes in chat and follow the user's editing preferences. When authorized to save or revise the plan, update its files in place. Preserve user edits and completed work. Leave source files, project settings and ignore rules alone during planning.
- A review request calls for findings. A request to explain or challenge a decision does not by itself change the plan. End with a link to the plan and the next unresolved decision or next actionable phase.

## Resume and track

- Planning approval alone does not authorize implementation. When the user explicitly requests implementation, follow the applicable coding workflow and stay within the authorized phases. Keep tests and other execution permissions separate.
- On resumption, compare the checklist with the working tree. Reconcile discrepancies before continuing. Record completed work, evidence, unverified items and the next step. A written test and a passing test are separate facts.
- When a decision changes, update affected steps and record the reason briefly. Surface blockers with the smallest decision needed to continue.
- Keep completed plans available until the user explicitly confirms cleanup. Remove only the confirmed task's plan files.
