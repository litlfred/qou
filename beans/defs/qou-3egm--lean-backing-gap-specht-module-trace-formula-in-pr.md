---
# qou-3egm
$schema: bean/1.0.0
title: 'Lean backing gap: Specht-module trace formula in prop:nucleon-block-spectral-coordinates'
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-19T04:30:00Z
parent: qou-j79y
---

Block `knots-particles-confinement/nucleon-block-spectral-coordinates`. Lean bundle `QOU.Confinement.nucleon_block_spectral_coordinates` (branch `claude/lean-backing-knots-1207`) states items 1, 2, 4, 5 and item 3 for the sum `blockTrace`, which is *defined* as the formula.

Missing: that tr_lambda(x^k) on the two-row Specht module S^lambda equals that sum (Gelfand-Tsetlin splitting along H_3 ⊂ H_6 ⊂ ..., Schur-Weyl identification of p3, p21 with spins 3/2, 1/2, coupling count M(j, r)), and that braid letters act on p3 by q^{±1} and on p21 with eigenvalues q, -q^{-1}. Literature first: Hecke branching rules (Mathas 1999, Iwahori-Hecke algebras and Schur algebras of the symmetric group) and Jimbo's q-Schur-Weyl duality (1986) may be citable for the decomposition.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Partly settled on main: the braid-letter eigenvalue item is already proved, by `PhotonPairPolygon.s0_quad` / `s1_quad` (positive letters satisfy sigma^2 = h sigma + 1, i.e. (sigma - q)(sigma + q^-1) = 0) and `p21Letter_inv`. A separate `p21Letter_hecke` lemma was written and dropped: it adds a Matrix-typed theorem, which the matrix-use ratchet blocks, and says nothing beyond s0_quad/s1_quad. Still open: that the block trace is the trace of x^k on the Specht module S^lambda (Gelfand-Tsetlin splitting and the Schur-Weyl identification). Stays todo.
