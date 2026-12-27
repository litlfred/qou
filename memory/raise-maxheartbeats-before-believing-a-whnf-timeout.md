---
$schema: folio-memory/v1
id: raise-maxheartbeats-before-believing-a-whnf-timeout
label: trap
summary: "raise `maxHeartbeats` BEFORE believing a `whnf` timeout"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`(deterministic) timeout at whnf, maximum number of heartbeats (200000)` reads
as "the proof is fine, this machine is slow". Measured 2026-09-04 on
`chi_v21_matrix_trace_identity`: at 4 000 000 heartbeats the declaration
elaborates in **28 seconds** and reports the actual failure, which was a `rw`
that never applied because `ring_nf` had already normalised its pattern away.
The tactic script had never proved the theorem at any budget.

So a timeout makes a **broken** proof indistinguishable from a **slow** one, and
the cheap test settles it. Do this before concluding anything about a timeout,
and certainly before recording one as an environment limitation.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
