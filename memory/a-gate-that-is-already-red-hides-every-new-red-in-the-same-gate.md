---
$schema: folio-memory/v1
id: a-gate-that-is-already-red-hides-every-new-red-in-the-same-gate
label: trap
summary: "a gate that is ALREADY red hides every new red in the same gate"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
On 2026-10-13, 10 of the 11 RED gates on `main` were already red at the shallow-clone
boundary (`7d0e674f04`, 2026-10-05), so each new defect landed as "same RED set".
Worked case: `079fd5e51b` committed `two_body_interface_bond_probe.py` AND its witness
as **0-byte files** and its message says *"precision-gates --changed: same RED set and
counts"* -- true of the gate NAMES, while it added a `Q0_PARSE_ERROR`. **Compare the
per-gate COUNTS before/after, never the RED list.** Dating trick that works on a shallow
clone: a detached worktree at the boundary commit (1.9 G here) + the 11 gate scripts run
directly with `PYTHONPATH` set to that tree's substrate -- ~5 min, says "already red then".

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
