---
# qou-4pk3
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:three-parameters-wedderburn (provedIn geckpfeiffer2000)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-12T01:15:00Z
---

Block `prop:three-parameters-wedderburn` (folio/quantum-observable-universe/mass-theory/three-parameters-wedderburn.ts) is provedIn `geckpfeiffer2000` (Ch. 7–8 (Tits's deformation theorem and Wedderburn–Artin decomposition H_n(q) ≅ ⊕_{λ⊢n} M_{f^λ}(K) of split semisimple Iwahori–Hecke algebras, specialised to n = 3: K ⊕ M_2(K) ⊕ K of dimension 1² + 2² + 1² = 6 with dim Z(H_3(q)) = 3)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-4pk3"]`.

The block's lean.ref today is `qou:HeckeTemperleyLieb.three_parameters_wedderburn`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
