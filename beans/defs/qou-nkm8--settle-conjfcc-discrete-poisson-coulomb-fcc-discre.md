---
# qou-nkm8
$schema: bean/1.0.0
title: 'Settle conj:fcc-discrete-poisson-coulomb: FCC discrete Poisson Coulomb for the helium-3 to tritium split'
status: completed
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:37:18Z
updated_at: 2027-01-01T18:00:00Z
parent: qou-dtg2
targets:
    - 'conj:fcc-discrete-poisson-coulomb'
    - 'conj:bohr-radius-categorical'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/fcc-discrete-poisson-coulomb.ts` (conj:fcc-discrete-poisson-coulomb, "FCC discrete Poisson Coulomb for the helium-3 to tritium split"). Lean carrier: `QOU.Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

Claimed 2026-12-22 by thread "Prove Bragg spacing for crystals" (milestone drain round 4, FCC slice).

## 2026-12-22 re-measured on main (thread "Prove Bragg spacing for crystals", drain round 4)

Still an active Conditional row on main: the scorecard reads it (scripts/generate-accuracy-scorecard.py, rows coulomb_3h_3he_fcc_poisson and the Q_beta(3H) comparison; computations/scorecard_epistemic_status.py line 366, Lean class FccDiscretePoissonCoulombClass). The conjectural content is the length identification (grid step = lambda-bar_pi) and the single-rigid-pair reading; the lattice facts (Poisson equation, Watson G(0)) are cited classical results. Proving it would need a derived nuclear length, which the corpus does not have (conj:bohr-radius-categorical is the atomic analogue, also open).
Released to todo: no proof route from the QOU axioms is available now, and no change of statement is proposed, so there is nothing to put on an owner card.

Claimed 2027-01-01 17:05Z by thread "Settle the Coulomb lattice conjectures" (epic qou-dtg2: af5p, ii93, jzsq, nkm8, x5zq). Plan: prove or refute, then sort under the one-rule ruling of 2027-01-01; no page change without the owner's card.

Result 2027-01-01 (branch claude/coulomb-lattice-conjectures-2027-01-01, not merged): all lattice facts proved for the actual Green function (`FccPairEnergy.fcc_pair_energy`). One rigid pair and the N47 length are readings: `rem:fcc-discrete-poisson-coulomb`. The two lattice readings agree iff q^2 d_Bor = (3/2) lambda_pi, so at most one is right. Waits for the owner's card.

2027-01-01 18:00Z: the owner tapped "Open it, all 14 rows Selected" (17:50:28Z). PR https://github.com/litlfred/qou/pull/22529 is open and ready; the Lean was split into smaller modules for the strangler checks, statements unchanged. Close this bean when it merges.

2027-01-01 18:58Z: settled; PR 22529 merged 18:49Z. Closed by thread "Settle the Coulomb lattice conjectures".
