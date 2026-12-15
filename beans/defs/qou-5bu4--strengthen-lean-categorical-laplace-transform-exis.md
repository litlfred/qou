---
# qou-5bu4
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-laplace-transform-exists — any R-linear Markov trace on End_C(A)'
status: completed
type: task
tags:
    - lean
created_at: 2026-12-08T00:26:43Z
updated_at: 2026-12-15T13:30:00Z
parent: qou-u3jb
---

Block categorical-laplace-transform-exists. The statement is narrowed to the module model (LinearMap.trace on End_R(M)). Strengthen QOU.CategoricalLaplaceExists.categorical_laplace_exists to an R-linear category C, an object A, any R-linear tr_M : (A ⟶ A) →ₗ[R] (𝟙_ C ⟶ 𝟙_ C) and E : A ⟶ A, proving f ↦ tr_M (f ≫ E) is R-linear via Linear.comp_smul / Preadditive.comp_add; then widen the block statement back to End_C(A) with the Markov trace.

2026-12-15 (thread 'Strengthen seven QOU-chapter Lean proofs'): done on main before this card. categorical-laplace-transform-exists.lean at main 088284e8 states categorical_laplace_exists for an R-linear category C (`[Category C] [Preadditive C] [Linear R C]`), any object A, any R-linear tr : End A →ₗ[R] T, and the block .md is already stated for End_C(A) with the Markov trace as example. Nothing left to do.
