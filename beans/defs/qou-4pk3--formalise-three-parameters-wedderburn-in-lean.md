---
# qou-4pk3
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:three-parameters-wedderburn (provedIn geckpfeiffer2000)'
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-14T23:46:57Z
parent: qou-pcit
---

Block `prop:three-parameters-wedderburn` (folio/quantum-observable-universe/mass-theory/three-parameters-wedderburn.ts) is provedIn `geckpfeiffer2000` (Ch. 7–8 (Tits's deformation theorem and Wedderburn–Artin decomposition H_n(q) ≅ ⊕_{λ⊢n} M_{f^λ}(K) of split semisimple Iwahori–Hecke algebras, specialised to n = 3: K ⊕ M_2(K) ⊕ K of dimension 1² + 2² + 1² = 6 with dim Z(H_3(q)) = 3)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-4pk3"]`.

The block's lean.ref today is `qou:HeckeTemperleyLieb.three_parameters_wedderburn`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): scrapped as a duplicate. The same block and the same done-when are tracked by qou-t2t6 (filed a day earlier under the same epic qou-pcit, with the specific statement to formalise); the work continues there.
