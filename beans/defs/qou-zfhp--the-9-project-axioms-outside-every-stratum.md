---
# qou-zfhp
$schema: bean/1.0.0
title: 'The 9 project axioms that sit outside every stratum'
status: in-progress
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-03T13:56:00Z
parent: qou-ifwe
---

Nine Lean axioms declared in qou, which 17 declarations depend on: HoefsmitMatrix_hecke_relation and HoefsmitMatrix_braid_relation (QOU.HeckeAlgebra.Hoefsmit), heckeFormalGenerator_T_relation (QOU.HeckeAlgebra.Formal), MarkovTrace_markov_axiom (QOU.HeckeAlgebra.MarkovTrace), three IwahoriHeckeAlgebra central-idempotent axioms (QOU.BraidKnot.IwahoriHeckeAPI), weierstrass_diff_eq_axiom (QOU.Archimedean.WeierstrassProjection) and b1_holds_at_row (QOU.AppendixSurreals.B1HyperbolicRowsTheorem). Check each against the open-conjecture ledger b9cj before working on it. Then either discharge it as a theorem, or make it an explicit hypothesis so the declarations using it get a real stratum. Medium.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Re-measured on main 7d3442341 (source grep + lean-direct). Eight of the nine baseline axioms are gone from source (deleted or proved; each file has a dated note). Live: b1_holds_at_row, plus three the census never saw because the 2026-11-21 cache has no QOU/GrobnerShirshov oleans: tensorOrder, tensorRewritingSystem, tensor_gs_basis (zero consumers; the system and order were unspecified data, so nothing about the tensor product followed). PR #10961 (issue #10916): b1_holds_at_row becomes class B1PerRowConjecture (no instance), b1_hyperbolic_rows takes it as [B1PerRowConjecture] and is now [propext, Classical.choice, Quot.sound]; the three GS axioms are removed with a history note. After it, the Lean library declares no axiom. Content-block siblings still declare 43 axioms in 19 files (outside the census; bean qou-i6cn). Owner options in docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 1.4. Stays open until the owner decides and the census is re-run on a reseeded cache.
