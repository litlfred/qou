---
# qou-zfhp
$schema: bean/1.0.0
title: 'The 9 project axioms that sit outside every stratum'
status: completed
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-31T16:25:00Z
parent: qou-stm0
---

Nine Lean axioms declared in qou, which 17 declarations depend on: HoefsmitMatrix_hecke_relation and HoefsmitMatrix_braid_relation (QOU.HeckeAlgebra.Hoefsmit), heckeFormalGenerator_T_relation (QOU.HeckeAlgebra.Formal), MarkovTrace_markov_axiom (QOU.HeckeAlgebra.MarkovTrace), three IwahoriHeckeAlgebra central-idempotent axioms (QOU.BraidKnot.IwahoriHeckeAPI), weierstrass_diff_eq_axiom (QOU.Archimedean.WeierstrassProjection) and b1_holds_at_row (QOU.AppendixSurreals.B1HyperbolicRowsTheorem). Check each against the open-conjecture ledger b9cj before working on it. Then either discharge it as a theorem, or make it an explicit hypothesis so the declarations using it get a real stratum. Medium.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Re-measured on main 7d3442341 (source grep + lean-direct). Eight of the nine baseline axioms are gone from source (deleted or proved; each file has a dated note). Live: b1_holds_at_row, plus three the census never saw because the 2026-11-21 cache has no QOU/GrobnerShirshov oleans: tensorOrder, tensorRewritingSystem, tensor_gs_basis (zero consumers; the system and order were unspecified data, so nothing about the tensor product followed). PR #10961 (issue #10916): b1_holds_at_row becomes class B1PerRowConjecture (no instance), b1_hyperbolic_rows takes it as [B1PerRowConjecture] and is now [propext, Classical.choice, Quot.sound]; the three GS axioms are removed with a history note. After it, the Lean library declares no axiom. Content-block siblings still declare 43 axioms in 19 files (outside the census; bean qou-i6cn). Owner options in docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 1.4. Stays open until the owner decides and the census is re-run on a reseeded cache.

## 2026-12-07T17:30Z (session_01Qmmkt5JSL8XN7vNxhvt1L4)

Re-measured on main 9c4af644b with a comment-aware scan: the Lean library declares **no axiom**; every "axiom" line under lean/ is in a history comment. The 9 left were all in content-block siblings (the "degenerate" group of the 2026-12-05 triage). Owner card 2026-12-07 16:30Z: "Restate on real definitions" (ruling row in owner-rulings.md). All 9 are gone in PR #12969: A_max (closed form pi/sqrt(4 ln q), both limits proved), figure-eight (library skew SYT count; b=0 iff row or column, proved both ways), braiding spectral step (monic quadratic in a 2-dim End(V⊗V), via QOU.Core.BraidingQuadratic), Tannaka–Krein (proved one-object coend bialgebra case), torus-knot IsNormalForm (real predicate) + division step (proved as stated; real content stays open, qou-n2un), Plancherel (proved over partitionsOf n with Z_n != 0). Cyclotomic factor: real statement as named class YLambdaRecipeCyclotomicFactor (no instance); proof needs the Z_n = (1+q^2)^n bridge to QOU.SchurWeyl.sum_dim_schurPrincipal. After #12969 merges, no axiom is declared anywhere under folio/. Stays open for: the cyclotomic bridge, and a census re-run on a reseeded cache.

## 2026-12-07T20:00Z (session_01Qmmkt5JSL8XN7vNxhvt1L4)

#12969 merged. The class it added was false as stated (ZMod 11, lambda=(3,2): a hook-5 denominator of (5) vanishes and x/0=0 changes Z_5 while D_(3,2) stays nonzero). PR #13019 corrects the hypothesis to 1+q^2 != 0 and q^(2k) != 1 for 1<=k<=n, then **proves** it: y_lambda_cyclotomic_via_recipe is a theorem, P_lambda = prod_cells (q^(2i) - q^(4+2j)) in Z[X], class removed. Also partitionFunctionZ_closed_form: Z_n(q) = (1+q^2)^n in any field under those hypotheses. Axioms [propext, Classical.choice, Quot.sound]. After #13019 merges nothing in this epic is assumed; left only: a census re-run on a reseeded cache, then close.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).

## 2026-12-31 — Verified Closed

All 9 project axioms and content-block sibling axioms are proved or retired (`#10961`, `#12969`, and merged PR `#13019` `acc7d41efd6f`). Verified on `origin/main` (`3e204429f3da`): a full comment-aware scan of all `33,583` `.lean` files under `folio/` confirms `0` live `axiom` declarations.
