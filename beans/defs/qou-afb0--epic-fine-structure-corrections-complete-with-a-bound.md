---
# qou-afb0
$schema: bean/1.0.0
title: 'EPIC: fine-structure constant, corrections complete to order n plus a proved bound on the rest'
status: in-progress
type: epic
priority: high
created_at: 2026-12-29T21:10:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-0uga
---

Owner, 2026-12-29 20:42Z: "start working on this.. put as epic under SM/phys mileston". 20:44Z: "go" on the normal form route.

Aim: say "complete up to order n, with a proved error" for the strength of the electric force, for an exactly stated quantity.

The quantity is the change of strength between two scales. The bare value is one number at one scale and drops out of that change.

Children: qou-afb1 (bound), qou-afb2 (elimination of sites), qou-afb3 (match with the formula), qou-afb4 (spin 1/2), qou-afb5 (weak and strong), qou-afb6 (gap held fixed).

Related: qou-3l2l (accuracy of the formula, under qou-10v9), qou-bqtl (lists of terms). No measured value in a proof, no fitting, q0 from axioms alone is off limits. Branch claude/fine-structure-remainder-bound-2026-12-29. Thread "Bound the fine-structure constant's correction series". Notes: /mnt/project-files/fine-structure-bound-2026-12-29/.

## 2026-12-29
First result: for spinless charged strands on a finite lattice with an open gap, all orders together shift the inverse strength by an amount between 0 and C/(1 - alpha C), with C the one-loop value; uniform in the volume. Audit docs/audits/2026-12-29-fine-structure-remainder-bound.md on the branch. Lean QOU/Transcendental/StandardModel/ChargedLoopBound.lean. No PR open; it needs the owner's tap.

## 2026-12-29, pull requests
https://github.com/litlfred/qou/pull/21611 holds the bounds, spinless and spin 1/2 (owner's tap 21:32Z). https://github.com/litlfred/qou/pull/21618 (draft) tracks the exact error formula and the open steps.

## 2026-12-29, 22:25Z, ready for the merge manager
Both pull requests are marked ready. First https://github.com/litlfred/mathlib4/pull/49 (general lemmas), with a merge commit because qou pins its head. Then https://github.com/litlfred/qou/pull/21618 (all bounds and the exact error formula). Two exploratory number scripts were admitted by the owner's tap 22:23:22Z.

## 2026-12-29, 22:43Z, both merged
mathlib4 PR 49 (22:42Z, merge commit) and then qou PR 21618 (22:42:47Z) are merged; main pins the right commit. Still open: the steps listed under "Left open" in PR 21618. The light-strand part of spin 1/2 is worked on in its own thread.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Merged `qou-ktne` (Bohr/Zeeman/g=2 session, PR #14740; remaining Bohr frequency rule `qou-gle4` moved here) and `qou-y2o9` (photon jet / audibility session, 6 completed items; remaining `qou-asw0`, `qou-yidh` moved here).
- Re-homed QED/electroweak precision items `qou-d0g5`, `qou-d0g7`, `qou-vewd` from retired handover `qou-s028`.
