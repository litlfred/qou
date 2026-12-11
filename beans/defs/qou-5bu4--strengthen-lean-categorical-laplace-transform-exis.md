---
# qou-5bu4
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-laplace-transform-exists — any R-linear Markov trace on End_C(A)'
status: todo
type: task
tags:
    - lean
created_at: 2026-12-08T00:26:43Z
updated_at: 2026-12-08T00:26:43Z
parent: qou-u3jb
---

Block categorical-laplace-transform-exists. The statement is narrowed to the module model (LinearMap.trace on End_R(M)). Strengthen QOU.CategoricalLaplaceExists.categorical_laplace_exists to an R-linear category C, an object A, any R-linear tr_M : (A ⟶ A) →ₗ[R] (𝟙_ C ⟶ 𝟙_ C) and E : A ⟶ A, proving f ↦ tr_M (f ≫ E) is R-linear via Linear.comp_smul / Preadditive.comp_add; then widen the block statement back to End_C(A) with the Markov trace.
