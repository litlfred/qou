---
# qou-ngcs
$schema: bean/1.0.0
title: Formalise UGB Theorem 2 beyond free algebras
status: completed
type: task
priority: normal
created_at: 2026-12-12T02:44:18Z
updated_at: 2026-12-14T23:39:29Z
parent: qou-1o8n
---

PR 13708 narrowed ugb-main-theorem-statement to the free associative algebra (theorem2_free). Open: general R-algebra free as module without quasi-zeros.

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)".

## 2026-12-22 closed: already on main
`folio/unital-groebner-bases/lean/UGB/UnitalGroebner/NormalFormsRing.lean`, no sorry: `theorem2_unital [Nontrivial R] {G : Set A} (hU : IsUnital b G) (hG : IsGroebnerBasis b G) : IsCompl (idealOf b G) (remainderModuleTilde b (idealOf b G)) ∧ Nonempty ((A ⧸ idealOf b G) ≃ₗ[R] remainderModuleTilde …)`, for any commutative ring R and any A free on a well-ordered monomial basis b. Quasi-zeros are allowed, so this is more general than the source.
The block thm:ugb-main keeps its link to `theorem2_free`: owner ruling 2026-12-19 (docs/coordination/owner-rulings.md, "A (no relink) + B in QOU").
