---
$schema: folio-memory/v1
id: why-the-hook-is-warn-only-and-runs-one-gate
label: stable
summary: "why the hook is warn-only, and runs one gate"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Three deliberate properties; do not "improve" them away. **It always exits
0** — a `PreToolUse` hook exiting non-zero stops the tool call, and a bare
container (no `mpmath`/`numpy`/`scipy`) is the *default* here, exactly when
a blocking hook would brick every commit; warn-on-commit was the owner's
choice 2026-08-25 and the push-side block was offered and **declined**.
**Ratchet only** — measured, ratchet 1.8 s vs full `precision-gates.sh`
3 m 12 s, and a hook runs before the tool call, so wiring the family in
buys avoidance, not safety. **Not a substitute for the preflight** — run
the family yourself.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
