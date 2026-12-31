---
# qou-nq18
$schema: bean/1.0.0
title: "N18, N20: Extensivity (N18): the cost is additive over independent parts"
status: in-progress
type: task
priority: normal
tags:
    - named-choices
    - decision-log
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-31T15:37:58Z
parent: qou-nt06
---

Open question DR-1107 in the decision log (decisions/records/DR-1107.json): can named choice N18, N20 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Mass tower ([assumed principles](#rem:mtower-assumed-principles); each relaxable)"). Rests on: nothing. Changing or retiring the choice needs the owner's card.

## 2026-12-23 — thread "Narrow the open N-table derivation gaps" (https://claude.ai/code/session_01Qmmkt5KtPtDigr7KY9h8VB)
N20 is narrowed to two requirements on a slot level (quadratic on one generator and free in each degree; character defined at every fugacity): PR 18345, issue 18318. N18 is narrowed to: the cost is one power series in the joint factor, additive on two levels. That and the independence of the exclusion axiom go in the second PR, issue 18371. Both rows stay active.

- 2026-12-26T16:22Z (thread "Narrow the open N-table derivation gaps"): PR #20033 (draft, issue #18371) adds `thm:trace-energy-rule`. The three definitions allow every polynomial in the mass as an energy, and none is additive; N18 is the choice that supplies additivity and the logarithm, so it cannot be dropped. Independence is from the three definitions only.

## 2026-12-31T15:37:58Z — claimed by the N-table worker (https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1), swarm item qou-sw31
Re-measured on main 8238b4b1a4. The question of DR-1107 (derive, merge, retire or keep) is answered on main for both rows; DR-1107 itself is still `raised`.
- N18 must stay: `thm:trace-energy-rule` (folio/meqou-standard-model/particles-defined/trace-energy-rule, Lean QOU/PreTranscription/T2TraceEnergyRule.lean, 0 sorry, added 9b001817c9 2026-12-24) shows no polynomial in the mass adds over independent particles, so the logarithm cannot be dropped. The row now states its choices (sign, independent levels, piece by piece; the logarithm is the definition); order-independence and multiplicativity of weights are derived (annexes `rem:extensivity-details`). Slot-level Lean: T2SlotLevelExtensivity.lean (0 sorry, 4732e28262 2026-12-23).
- N20 is one choice (finite degree of a slot level); totality is derived. Lean MathlibExt/HeckeLineDegree.lean (0 sorry, 9828daa192 2026-12-29).
- "Drain the baseline from 19 to 12" is not a drain: scripts/named-choices-baseline.json lists active IDs (19), and the ratchet deliberately keeps the seven convention/identification IDs (N12, N26, N32, N37, N45, N72, N74) in it so they cannot be re-added silently; `--check` reports 12 counted, 19 IDs, baseline 19. Nothing to change without removing rows.
- Not checked here: that the three Lean files compile on v4.35 in this container (no cache restored); the `sorry` counts are greps.
**Missing before this can close:** the owner's decision recorded on DR-1107 ("stays a choice, narrowed"), since closing a decision-log question is a count-adjacent ruling. No new Lean is owed that I can see. Not closed by me.
