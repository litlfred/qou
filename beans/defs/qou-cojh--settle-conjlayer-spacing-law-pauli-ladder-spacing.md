---
# qou-cojh
$schema: bean/1.0.0
title: 'Settle conj:layer-spacing-law: Pauli-ladder spacing law over the tetrahedral fold layers'
<<<<<<< HEAD
status: in-progress
=======
status: todo
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:39:01Z
<<<<<<< HEAD
updated_at: 2027-01-01T17:20:00Z
=======
updated_at: 2027-01-01T05:05:00Z
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
parent: qou-dtg3
targets:
    - 'conj:layer-spacing-law'
    - 'conj:pauli-ladder-fermi-spacing'
    - 'prop:rydberg-scale-balance'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/layer-spacing-law.ts` (conj:layer-spacing-law, "Pauli-ladder spacing law over the tetrahedral fold layers"). Lean carrier: `QOU.Nuclear.LayerSpacingConjectures.LayerSpacingLaw`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math. Verdict: open; card M. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-23 not derived; the premises leave ε free (thread "Derive the Pauli ladder spacing")

Branch `claude/project-thread-avgz2j`, note `docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md`. No PR yet (owner card).
- On the fold closures this law and `conj:pauli-ladder-fermi-spacing` hold together only for `w = 0`, `c₀ = 4ε` (`layer_width_eq_zero`).
- So the scored instance (`c₀ = 0`, `w ≠ 0`) contradicts the Fermi law: they are alternatives. `w` is still not derived. Bean stays open.

## 2026-12-26 note from thread "Derive the Pauli ladder spacing"

- PR #18423 is merged. PR #20166 (issue #20163): the twisted Dirac operator links no two lattice sites, so it gives no hopping of nucleons (`docs/audits/2026-12-26-dirac-operator-links-no-sites.md`).
- Owner, 21:40:38Z: the hopping rule (touching sites, equal weight, constant wave free) is **not** adopted; keep looking for a derivation.
- The bond e = q - sigma, summed over touching nucleons, moves a proton between sites; at q = 1 it is the contact Laplacian (Lean, not in the repo: `/mnt/project-files/first-principles-2026-12-24/nucleon-motion/bond-moves-proton.md`). It is part of the bond, so it is not an extra energy, and it moves no nucleon to an empty site. Bean stays open.

## 2026-12-27 note from thread "Derive the Pauli ladder spacing"

- PR #20166 is merged. PR #20323 (issue #20321, owner approved the merge 00:53:07Z): `QOU/Nuclear/BondMovesProton.lean` and `docs/audits/2026-12-27-bond-moves-proton.md`. The bond e = q - sigma moves a proton between nucleons (graph Laplacian at q = 1); the fall with distance is conditional on N47 and `CrossingStrandBondRangeHypothesis`.
- Still open: a whole nucleon stepping to an empty site. A hop, a cost and a sign are not fixed; the paper has no definition of an empty site.

## 2026-12-27 second note from thread "Derive the Pauli ladder spacing"

- PR #20323 is merged. PR #20352 (issue #20350, owner approved the merge 02:25:49Z): an empty site read as the unit object 1 has one hop up to a number, with no energy, and gives no position in space.
- Owner, 02:25:26Z: the hydrogen motion hypothesis (energy of motion = network power, `prop:rydberg-scale-balance`) is **not** used for nucleons; keep looking for a derivation.
- Not in the repo: every requirement checked holds for every strength K of a network motion energy, K = 0 included (`/mnt/project-files/empty-site-2026-12-27/WHAT-CAN-FIX-MOTION.md`). Bean stays open.

## 2026-12-27 nucleon motion merged (PR #20453)
See `qou-v0gn`. The energy of motion is conditional on N64 and the time reading; the layer spacing is still not derived. Stays open.
<<<<<<< HEAD


## 2027-01-01 claimed (thread "Derive the missing strong binding", epic qou-dtg3 drain)

Claimed by the h1e0 thread (session https://claude.ai/code/session_01VQDpPe44wk91h2BTDLJ3dd) on the coordinator's hand-off. Plan: prove, refute or sort under the owner ruling of 2027-01-01 (relabelling rule, PR #22398). Real open questions stay conjectures; a math PR waits on the owner's tap.
=======
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
