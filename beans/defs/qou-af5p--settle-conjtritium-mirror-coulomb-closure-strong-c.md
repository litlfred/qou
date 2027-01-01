---
# qou-af5p
$schema: bean/1.0.0
title: 'Settle conj:tritium-mirror-coulomb-closure: Strong charge symmetry $\\chi_{pp} = \\chi_{nn}$ on the three-nucleon triangle'
status: completed
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:45:58Z
updated_at: 2027-01-01T18:00:00Z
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

Claimed 2027-01-01 17:05Z by thread "Settle the Coulomb lattice conjectures" (epic qou-dtg2: af5p, ii93, jzsq, nkm8, x5zq). Plan: prove or refute, then sort under the one-rule ruling of 2027-01-01; no page change without the owner's card.

Result 2027-01-01 (branch claude/coulomb-lattice-conjectures-2027-01-01, not merged): Lean `TritiumMirrorClosure.tritium_closure_of_lowering` proves chi_pp = chi_nn and the endpoint formula for a bond commuting with double isospin lowering. That the model's bond does so is the reading `rem:tritium-charge-symmetry-reading`. Waits for the owner's card.

2027-01-01 18:00Z: the owner tapped "Open it, all 14 rows Selected" (17:50:28Z). PR https://github.com/litlfred/qou/pull/22529 is open and ready; the Lean was split into smaller modules for the strangler checks, statements unchanged. Close this bean when it merges.

2027-01-01 18:58Z: settled; PR 22529 merged 18:49Z. Closed by thread "Settle the Coulomb lattice conjectures".
