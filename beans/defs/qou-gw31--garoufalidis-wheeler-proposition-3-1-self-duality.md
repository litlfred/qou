---
# qou-gw31
$schema: bean/1.0.0
title: 'Garoufalidis-Wheeler Proposition 3.1: self-duality of the generalised q-hypergeometric module'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T02:55:00Z
updated_at: 2026-12-27T07:10:00Z
parent: qou-sfms
---

Claim modularqholonomicmodules#proposition:3.1 (also Beukers-Jouhet, Thm 1.3). On main the Theorem 1.4 files prove the duality of the solution matrices at one point (`lowerWronsk_dual`, `prodMatrix_dual`), without the matrix Q as a gauge equivalence and without the claim id.

## Done when

- A Lean theorem gives Q in GL_r over the rational functions with equation (118), over a commutative ring where the parameters allow it, and equation (119) for the solution matrices.
- The cited-result audit lists the claim as proved.

2026-12-27 03:05Z: over a commutative ring, the parameter shifts are proved in Lean as isomorphisms of companion modules (cyclic solutions). Next: the pairing matrix P of (120), then (118), then (119).

2026-12-27: proved in Lean, equations (118) and (119) with one invertible matrix Q over a localization of Z[q,a,b][t] (a domain): `garoufalidis_wheeler_proposition_3_1`, axioms propext, Classical.choice, Quot.sound. (119) is stated for |q| < 1, where the series of U converge. Copies in /mnt/project-files/cited-results/garoufalidis-wheeler-3-1/. Next: small modules, repository checks, owner card.

2026-12-27: local commit c8ba7b5fa1 on main f3e3eb75fd: 16 ratchets clean, paper preflight pass, KG-UPDATE pass, audit lists the claim as proved. Patch in /mnt/project-files/cited-results/garoufalidis-wheeler-3-1/. Owner card posted; no PR before the answer.

2026-12-27: owner card tap 03:51:11Z, "Open it, merge when checks pass". PR https://github.com/litlfred/qou/pull/20416 opened at 459c06807a (DR-3380).

2026-12-27: PR https://github.com/litlfred/qou/pull/20416, main merged in, new head a51b098b07, GitHub preflight passes, labelled ready-to-merge.

2026-12-27: PR #20416 merged (272eff99d9); audit on main 9e9172ede1 lists the claim as proved (`garoufalidis_wheeler_proposition_3_1`). Closed.
