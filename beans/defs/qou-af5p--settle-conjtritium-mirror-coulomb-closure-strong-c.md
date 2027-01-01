---
# qou-af5p
$schema: bean/1.0.0
title: 'Settle conj:tritium-mirror-coulomb-closure: Strong charge symmetry $\\chi_{pp} = \\chi_{nn}$ on the three-nucleon triangle'
<<<<<<< HEAD
status: in-progress
=======
status: todo
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:45:58Z
<<<<<<< HEAD
updated_at: 2027-01-01T17:05:00Z
=======
updated_at: 2027-01-01T05:05:00Z
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
parent: qou-dtg2
targets:
    - 'conj:tritium-mirror-coulomb-closure'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/tritium-mirror-coulomb-closure.ts` (conj:tritium-mirror-coulomb-closure, "Strong charge symmetry $\\chi_{pp} = \\chi_{nn}$ on the three-nucleon triangle"). Lean carrier: `QOU.Nuclear.NineStrandConditionalDischarge.StrongChargeSymmetryK3`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-23 results (thread "Derive the nuclear charge distribution")

Branch claude/project-thread-z2s5g1, audit docs/audits/2026-12-23-nuclear-charge-distribution.md. No PR yet: the owner is asked first. Bean stays open.

ChargeSymmetryIndependence.lean: commuting with isospin lowering forces chi_pp = chi_nn; commuting with the braiding and the charge does not. A readout weighted by K x K (quantum trace) breaks it unless q^4 = 1. Missing: that the strong bond is a plain-trace readout of an operator commuting with lowering. The 3H/3He split stays with the beta decay thread.

2026-12-23: these results are in PR https://github.com/litlfred/qou/pull/18432 (issue #18431).

## 2026-12-23: does the paper supply the premise?

Lean `QOU/Nuclear/StrongBondFlavourBlind.lean`. The ruled bond word e = q − σ commutes with isospin lowering on any number of strands, and every letter α + βσ reads the same value on pp and nn. A ratio of traces over one charge sector is charge symmetric for the plain and for the quantum trace (generic q); an unnormalised quantum trace is not, unless the plain trace is zero. Missing: the identification of the strong part of a nucleus with a function of such a ratio over its charge sector. The production placement is not one. The bean stays open.
<<<<<<< HEAD

Claimed 2027-01-01 17:05Z by thread "Settle the Coulomb lattice conjectures" (epic qou-dtg2: af5p, ii93, jzsq, nkm8, x5zq). Plan: prove or refute, then sort under the one-rule ruling of 2027-01-01; no page change without the owner's card.
=======
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
