---
# qou-86jb
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:drinfeld-kohno-theorem (provedIn kassel1995)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T22:17:46Z
---

Block `prop:drinfeld-kohno-theorem` (folio/quantum-observable-universe/mass-endomorphism/drinfeld-kohno-theorem.ts) is provedIn `kassel1995` (Thm. XIX.4.2 (after Kohno 1987 and Drinfeld 1990)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-86jb"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

- (relayed by drain manager) 2026-12-20 qou-86jb (Drinfeld–Kohno): status note in PR #16355, KZ flatness via KZHolonomy.kzOp_commute; monodromy ≅ R-matrix not started.

- 2026-12-22: qou-rzug (same block, same source) scrapped as a duplicate of this bean.

## 2026-12-22 — claimed (thread "Prove cited quantum-group results in Lean"); plan for general V, by cabling
Known: `KohnoTypeA d N` (lane 2, branch lane2-wave8): the theorem for V = C^d. For V a summand of W = (C^d)^{tensor k} (all of sl_2's modules), non-resonant coupling:
1. KZ on N = nk points in n clusters z_a + e*zeta_s. Along a path moving the clusters rigidly the cluster-internal terms of the form vanish, so as e -> 0 the coefficient converges uniformly to the KZ form of W on n points (`MathlibExt/KZHolonomy/BlockFourT.blockSum`).
2. In e the flat section is Fuchsian: F = H(e) e^D, D = sum over clusters of the Casimir, H(0) = 1 (`FuchsianAnalytic`). D commutes with the limit holonomy. The conjugate of the N-point holonomy is e^D K e^-D, analytic in e and so constant when no two eigenvalues of D differ by a nonzero integer. So the cabled N-point holonomy is conjugate to the n-point holonomy on W, exactly.
3. The cluster path and the product of half-turns of the block permutation are homotopic by a straight line: each inverted pair passes through the upper half plane.
4. Cluster-internal half-turns converge in the same way, so the q-symmetriser goes to an equivariant idempotent, conjugate to the classical one; restrict to V.
