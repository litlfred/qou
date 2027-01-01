---
# qou-jzsq
$schema: bean/1.0.0
title: 'Settle conj:watson-fcc-thomson-blob-coulomb: Watson–FCC Thomson ground state with the annular blob'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - observations
    - github-issue
created_at: 2026-12-07T23:46:47Z
updated_at: 2027-01-01T18:00:00Z
parent: qou-dtg2
targets:
    - 'conj:watson-fcc-thomson-blob-coulomb'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/watson-fcc-thomson-blob-coulomb.ts` (conj:watson-fcc-thomson-blob-coulomb, "Watson–FCC Thomson ground state with the annular blob"). Lean carrier: `QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

Claimed 2026-12-22 by thread "Prove Bragg spacing for crystals" (milestone drain round 4, FCC slice).

## 2026-12-22 re-measured on main (thread "Prove Bragg spacing for crystals", drain round 4)

Still an active Conditional row on main: the scorecard reads it (coulomb_3h_3he_watson_fcc, mirror_coulomb_watson_fcc, dd_mirror_split_watson_fcc; d_Bor = 8 G_q hbar c / m_p with the q0^-2 blob). The conjectural content is the length d_Bor with the annular blob and the 3He single-pair ground state; the Green-function facts are cited. No derivation of d_Bor or of the blob weight from the axioms exists on main.
Released to todo: no proof route from the QOU axioms is available now, and no change of statement is proposed, so there is nothing to put on an owner card.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12015 (#12015: Option 1: exact FCC cluster Coulomb energy as a lattice response (Watson Green's function), exact ordering and bordered-inverse update), linked 2026-12-22 when the owner chose "File all of them".

Claimed 2027-01-01 17:05Z by thread "Settle the Coulomb lattice conjectures" (epic qou-dtg2: af5p, ii93, jzsq, nkm8, x5zq). Plan: prove or refute, then sort under the one-rule ruling of 2027-01-01; no page change without the owner's card.

Result 2027-01-01 (branch claude/coulomb-lattice-conjectures-2027-01-01, not merged): one clause is false as stated. Lean `FccPairEnergy.exists_lt`: two charges on the whole FCC lattice have no ground state; the nearest-neighbour pair is least only on three mutually touching sites. Lattice facts proved as `prop:fcc-charge-pair-energy` (Watson value, 3/(2 pi |v|) decay). The rest (cluster, length d_Bor with q^-2, d+d split) is a reading: `rem:watson-fcc-thomson-blob-coulomb`. Waits for the owner's card.

2027-01-01 18:00Z: the owner tapped "Open it, all 14 rows Selected" (17:50:28Z). PR https://github.com/litlfred/qou/pull/22529 is open and ready; the Lean was split into smaller modules for the strangler checks, statements unchanged. Close this bean when it merges.

2027-01-01 18:58Z: settled; PR 22529 merged 18:49Z. Closed by thread "Settle the Coulomb lattice conjectures".
