---
$schema: folio-memory/v1
id: the-type-fix-and-the-context-fix-are-each-useless-alone-and-the-type-f
label: trap
summary: "the type fix and the context fix are each USELESS alone, and the type fix measures as ZERO"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Same arc, and it is the part that would have ended the investigation early.
Switching `atom_character_raw`'s `math.log` to `mp.log` **first**, before
wrapping it in `workdps`, moved **0.00e+00 on four partitions** — because at
dps 15 `mp.log` and `math.log` agree to the bit. The obvious reading is "no
effect, revert it".

The correct reading is that the *other half* was missing: `mp.log` at ambient
precision is float64, and `workdps` around a `math.log` narrows anyway. Only
both together move anything.

**So a zero from half of a two-part precision fix is not evidence the half is
useless.** Land both, then measure. The same applies to `mpf` seeds vs the
arithmetic that consumes them.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
