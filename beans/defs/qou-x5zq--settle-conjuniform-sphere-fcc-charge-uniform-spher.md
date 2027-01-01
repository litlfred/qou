---
# qou-x5zq
$schema: bean/1.0.0
title: 'Settle conj:uniform-sphere-fcc-charge: Uniform-sphere charge on the FCC cell volume'
<<<<<<< HEAD
status: in-progress
=======
status: todo
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:46:25Z
<<<<<<< HEAD
updated_at: 2027-01-01T17:05:00Z
=======
updated_at: 2027-01-01T05:05:00Z
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
parent: qou-dtg2
targets:
    - 'conj:uniform-sphere-fcc-charge'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/uniform-sphere-fcc-charge.ts` (conj:uniform-sphere-fcc-charge, "Uniform-sphere charge on the FCC cell volume"). Lean carrier: `QOU.Nuclear.NuclearBindingConjectures.UniformSphereFccCharge`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

Claimed 2026-12-22 by thread "Prove Bragg spacing for crystals" (milestone drain round 4, FCC slice).

## 2026-12-22 re-measured on main (thread "Prove Bragg spacing for crystals", drain round 4)

Still read on main: computations/scorecard_epistemic_status.py line 794 lists UniformSphereFccCharge; it underlies fcc-site-sum-ball-limit-conjectures. The conjectural content is that the charge is uniform over A Wigner-Seitz cells with nearest-neighbour distance 3/2 lambda-bar_pi; the cell volume l^3/sqrt2 and the 3/5 Z(Z-1) law are classical. Related open work: qou-fcct (one radius law), where law H and the strand-pair fold (conj:charge-surface-is-strand-pair-fold) supersede a uniform sphere for light nuclei, but no owner ruling retires this row.
Released to todo: no proof route from the QOU axioms is available now, and no change of statement is proposed, so there is nothing to put on an owner card.

## 2026-12-23 results (thread "Derive the nuclear charge distribution")

Branch claude/project-thread-z2s5g1, audit docs/audits/2026-12-23-nuclear-charge-distribution.md. No PR yet: the owner is asked first. Bean stays open.

UniformSphereVersusSites.lean: class UniformSphereFccCharge is empty over characteristic-0 domains (its law is asked at A = 0), so he3 was vacuous; asking A >= 1 repairs it, and then the energy must be a parameter. For Z >= 2, A <= 10 the sphere energy exceeds that of any placement on packed sites (potential at most 1/r); the bound 10 is sharp. Owner decision needed on the repair.

2026-12-23: these results are in PR https://github.com/litlfred/qou/pull/18432 (issue #18431).
<<<<<<< HEAD

Claimed 2027-01-01 17:05Z by thread "Settle the Coulomb lattice conjectures" (epic qou-dtg2: af5p, ii93, jzsq, nkm8, x5zq). Plan: prove or refute, then sort under the one-rule ruling of 2027-01-01; no page change without the owner's card.
=======
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
