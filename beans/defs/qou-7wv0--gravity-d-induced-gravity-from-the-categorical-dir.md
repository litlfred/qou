---
# qou-7wv0
$schema: bean/1.0.0
title: 'Gravity D: induced gravity from the categorical Dirac operator (spectral action) — open, unlikely'
status: todo
type: task
priority: low
created_at: 2026-11-29T16:44:45Z
updated_at: 2026-12-20T12:41:22Z
parent: qou-e5dy
targets:
    - 'prop:dirac-power-expansion'
---

1/G as the second heat-kernel coefficient of D_∇². Obstacles: D_∇ is finite-dimensional per tower level (no Λ² growth), the Fefferman metric is Lorentzian, and Λ is a new scale.

Source: /mnt/project-files/gravity-newton-g-2026-11-29/report.md (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-03: PR #11032 (issue #11030)
prop:dirac-power-expansion (QOU/Core/DiracPowerExpansion.lean, sorry-free): over a generic ring, t(D^4) splits into 6 rotation classes; the first quadratic-curvature term is q^-4 t(X^4). With nabla and xi fixed, tr(D^k) does not depend on int_A, so powers of D give no R_int term: gravity has to be added (N27/N28). Still open: (1) define wedge_q so F wedge *F is typed; (2) compute t(D^4) on an explicit H_3 fibre; (3) whether the categorical trace equals the Frobenius form int_A (N13-type).

## 2026-12-03: candidate wedge_q
PR #11040 (issue #11038): Woronowicz q-antisymmetriser P = [2]^-1 (q - sigma), sorry-free (P^2 = P, sigma P = -q^-1 P). Still open: whether Omega^1 (x) Omega^1 carries that braiding, and star_q. Note: docs/audits/2026-12-03-woronowicz-wedge-and-d2-split.md.



2026-12-20 triage (drum/spectral lane): left todo. A gravity-sector conjecture needing an owner steer on direction; no derivation route from the vacuum ring found in this pass. Not claimed.
