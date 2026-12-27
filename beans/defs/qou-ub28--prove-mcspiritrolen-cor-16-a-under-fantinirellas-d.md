---
# qou-ub28
$schema: bean/1.0.0
title: Prove McSpirit–Rolen Cor. 1.6 (a) under Fantini–Rella's definition without the Euler product
status: completed
type: task
created_at: 2026-12-24T00:46:00Z
updated_at: 2026-12-27T11:58:00Z
---

Owner ruling 2026-12-24 (card option 'Both: erratum, then relaxed proof'). Issue https://github.com/litlfred/qou/issues/18594. Erratum (f) and the non-multiplicativity proof are in https://github.com/litlfred/qou/pull/18595. Remaining: make ResurgenceTheory.ModularResurgent concrete with Fantini–Rella Defs. 3.1–3.2, dropping the Euler product, and prove (a) for Type-4 Eichler integrals.

2026-12-27 06:40Z: claimed by thread "Prove cited quantum-group results in Lean" (lane R5-N1). Plan: a concrete definition of modular resurgent series (meromorphic Borel transform with simple poles A*m, whose residues are the coefficients of Dirichlet series with an entire continuation; no Euler product) and of the median Borel-Laplace sum; then clause (a) from the ray integrals of f(tau)(tau-z)^(k-2) based at -d/c, all weights k = m + 1/2.

2026-12-27: McSpirit-Rolen Cor 1.6 (a), out of tree in /mnt/project-files/cited-results/mcspirit-rolen-1-6/: concrete IsMedianSum and IsModularResurgent with uniqueness; median sum = mean of the two ray integrals; simple poles, Stokes constants, entire L-function; the flip t -> -1/(c^2 t). Next: cusp decay, coefficient growth, quantum modularity.

- 2026-12-27: McSpirit–Rolen Corollary 1.6 (a), commit 72f8508943 (local, patch in /mnt/project-files/cited-results/mcspirit-rolen-1-6): 16 of 16 ratchets clean vs 636d864766, KG-UPDATE PASS; decision card posted, waiting for the owner. Clause (b) and the quantum-modular half of (c) proved in scratch; the median-sum half of (c) in progress.

- 2026-12-27: McSpirit–Rolen Corollary 1.6, all three clauses proved: `mcSpirit_rolen_corollary_1_6`, commit adca6e12d0 on top of 72f8508943 (local, patches a and bc in /mnt/project-files/cited-results/mcspirit-rolen-1-6). Axioms propext, Classical.choice, Quot.sound. 16 of 16 ratchets clean and paper-preflight pass vs 636d864766, KG-UPDATE PASS, audit rung proved. One decision card for the whole corollary replaces the card for (a); waiting for the owner.
- 2026-12-27. Owner card tap 10:57Z "Open it, merge when checks pass". PR 20566 opened, head 2fca5ef184b9d0331248f289d2d5216380fbc979 (DR-3386).
- 2026-12-27: PR #20566 merged (5721bdcfb9); head 2fca5ef184 is an ancestor of main. The cited-result audit on main 3c12f9a249 (with the next local proof on top) lists `arxiv-2505.00799v2#corollary:1.6` as proved. Closed.
