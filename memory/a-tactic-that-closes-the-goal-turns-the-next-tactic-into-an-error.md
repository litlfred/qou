---
$schema: folio-memory/v1
id: a-tactic-that-closes-the-goal-turns-the-next-tactic-into-an-error
label: trap
summary: "a tactic that closes the goal turns the NEXT tactic into an error"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`No goals to be solved` at a `ring`/`rfl` line almost always means the
preceding tactic already finished. Seen three times in one sweep:

- `rw [...]` then `ring` — `rw` tries `rfl` afterwards
  (`typed-b3-sub-braid-extraction:216`)
- `field_simp` then `ring`, twice (`u-coordinate-discharges:82,104`)

Delete the trailing tactic. It is not proof drift in the mathematics, it
is a Mathlib tactic that got stronger.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
