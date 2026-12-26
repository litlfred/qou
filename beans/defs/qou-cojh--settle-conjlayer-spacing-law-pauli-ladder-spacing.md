---
# qou-cojh
$schema: bean/1.0.0
title: 'Settle conj:layer-spacing-law: Pauli-ladder spacing law over the tetrahedral fold layers'
status: todo
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:39:01Z
updated_at: 2026-12-26T21:50:00Z
parent: qou-dtrs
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
