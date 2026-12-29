---
# qou-vact
title: 'Volume form as a stationary action; relation to the canonical action and N28'
status: in-progress
type: task
priority: normal
tags:
    - axioms
    - coordinate-free
    - action
created_at: 2026-12-29T18:20:00Z
updated_at: 2026-12-29T18:20:00Z
parent: qou-x2v3
---

**Asked.** Owner, 2026-12-29 17:58Z and 18:00Z ("prove thm -- makes a stationary action principle well defined"), 18:01Z (all mixed derivatives, recursively on successive quotients).

**Done.**
- Theorem and proof: note `volume-form-action-2026-12-29/note.md` in the project files; Lean `VolumeFormAction.lean` beside it and on branch `claude/volume-form-action-2026-12-29` (Lean 4.35, no sorry). Tower of stages = all partials of length two; points = algebra maps out of the ring; scale and chart independence; Noether identities. With axiom N2: the laws determine the form up to a unit, left partials suffice, the chain ends. Counterexample without N2: x^3 + y^3 and x^3 - y^3. No lower bound in odd degree.
- `prop:qou-canonical-action` is separate: not the volume form, and not built from it alone. The connection and the gravity summand are extra. N28 and the count do not change.

**Waits on.** PR #21579 (owner tap 18:18Z), base `main`, a draft until #21572 is on `main`; then merge `main` in, rerun the checks and mark it ready. The outside merge manager merges. By hand only: N2 gives the lowest-degree exactness used in item 5 (bean qou-sdgk may cover it in Lean).

**Open.** (1) Does the degree-four form on the frame of V and its dual come from the volume form of V? If so N28 could be reworded. (2) The volume form of a sum of independent strands gives both sets of laws and the crossing relations: expected.
