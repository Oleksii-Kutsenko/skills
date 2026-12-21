---
name: python-design-guardrails
description: Python design rules for writing or reviewing Python code. Covers explicit APIs, SOLID/SRP, KISS, construction invariants and factories, private naming, descriptive names, and enums. Use when proposing, reviewing, or writing Python code.
---

# Python Design Guardrails

- Follow "Explicit is better than implicit": avoid DWIM APIs (permissive unions, speculative overrides, or silent None no-ops), and update tests rather than weakening production functions around them.
- Follow SOLID principles (especially SRP): keep each function and class focused on one clear job rather than mixing in caller-side filtering or unrelated concerns.
- Extend existing owning abstractions: if a class already owns a directory, resource, or lock invariant, add a method on it instead of writing a free function that bypasses it.
- Keep state and locks scoped to the owning object or directory instead of packing independent objects into one shared file behind a global lock.
- Put a class's own persistence and state-update methods on that class rather than pushing them onto its callers.
- Prefer simple return types over `(value, flag)` tuples when the caller already holds the state needed to distinguish outcomes (e.g., `T | None` instead of `tuple[T | None, bool]`).
- Do not blindly append to already-bloated classes or signatures: when adding fields, parameters, or responsibilities would push an existing unit over the edge, pause and propose a small cohesive extraction (e.g., grouping related config fields or arguments) instead of matching the bloat.
- Follow KISS: extract a helper when it reduces cognitive load or duplication, not as a trivial wrapper around one obvious statement or try/except.
- Stay proportional to the stated scope: do not add defensive helpers for implausible edge cases in self-written data, or extra enum/wrapper layers where a plain dataclass suffices.
- Prefer plain functions over @contextmanager and teardown/restore ceremony unless lifecycle cleanup actually buys something (KISS / YAGNI).
- Ensure every instance satisfies its class invariants upon construction. Avoid two-phase initialization where an object is unusable until a separate setup call. Prefer @classmethod (or async) factories when setup involves I/O or multi-step assembly, reserving partial state for explicit builders and lazy caches.
- Use a leading _ only for genuine internal implementation details hidden from callers. Never add it arbitrarily to standalone helpers or entrypoints.
- Use explicit, descriptive names matching existing codebase terminology, keep naming symmetric across sibling functions, and prefer enums (Enum, StrEnum, etc., as appropriate) over raw literal keys and ad-hoc validation.
