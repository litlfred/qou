---
# qou-p0l3
$schema: bean/1.0.0
title: Prove both atom-trace pole orders in Lean and retire the 18Z+21N+1 passages
status: in-progress
type: task
priority: normal
created_at: 2026-12-23T07:10:41Z
updated_at: 2026-12-23T07:10:41Z
parent: qou-5vkl
---

Owner card tap 2026-12-23 07:08Z, option "Open the full PR" on "Open the math PR that makes the atom-trace pole orders fully Lean-proved?" (thread "Drain the stability backlog chores").

Scope: add `QOU/MassTheory/AtomTracePoleOrderCleared.lean` (cleared identity; pole order 12Z+20N+14 at u = 0 and (u^4+1)^(3Z+N-1), for all Z, N >= 1); point `prop:per-nucleon-shift-additive-linearity` at it and state the second law; retire the unused `lean/QOU/BraidsAndKnots/per_nucleon_shift_additive_linearity.lean` to fsh-guts; bring the 18Z+21N+1 passages (roadmap gap 8, CrystalRMatrixSubLemma, AtomTracePoleOrder header, DFrameClosedFormExponents, d_u_closed_form_proof.py header) in line. Follows the finding recorded on qou-vfy1.

## Done when
The PR is merged with lean-direct exit 0, no sorry, standard axioms only.
