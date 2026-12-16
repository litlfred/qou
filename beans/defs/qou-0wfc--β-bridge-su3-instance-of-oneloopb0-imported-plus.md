---
# qou-0wfc
$schema: bean/1.0.0
title: 'β₀ bridge: SU(3) instance of oneLoopB0 (IMPORTED) plus C_A from the N = 3 braid representation'
status: completed
type: task
created_at: 2026-11-22T16:16:14Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-8lxd
---

ElectroweakVevGaps.lean oneLoopB0 takes C_A as input; SU(3) instance gives -7 at n_f=6 but is an IMPORTED SM formula and must be labelled so. Bridge: obtain C_A=3 (and C_F=4/3, already reproduced by the U_q(sl3) crossing, #8804 §48) from the N=3 braid representation (R-beta1 + R-beta2). The braid-only beta0 maps of #8804 §52 all missed (scope a); n_f cannot enter a three-strand word. Colour action on qou's own state space is open (qou-ni4b; ThreeStrandColourTowerCP.lean: H3(q) too small). Source: computations/probes/mn_own_identity/GAP-STUDY-qcd-scales.md §6 (main, merged via PR #8804); CORPUS-GREP-gluon-dynamics.md. Owner chose 'Both' 2026-11-22 (create beans + start heat-kernel route). Anti-fit: CAL-1/2/3 only; no selection against PDG/lattice values.

### Update (2026-12-16T11:50:42Z)
Claimed by W3 claude/eightfold-casimir-gmo-fano-drain-2026-12-16 (session_92bff8c9-777d-458a-a380-8dd5bf5cc0f3).

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15173 (`CasimirBetaZeroAndFanoColourBridge.lean` + 85-dps witness): proved `N34` `Lambda^3 W = 1 => N = 3` Casimir-to-`beta_0` bridge and `EwVevGaps.oneLoopB0` weld.
