# F16r pre-registration — prove the two P-dag premises (R-schur, R-dag) in Lean

Written 2026-12-01, before the Lean. Request (user, verbatim): *"resolve/build -c ategory-level
premises: the dagger-compatibility and one-dimensional-hom-space premises are still cited, not
proved in Lean."* Follows F16q (#10703, `f16q_pdag.lean`, merged).

## Plan

- **R-schur (to prove from Mathlib).** C is a ℂ-linear, preadditive monoidal category with
  linear whiskering (`MonoidalLinear ℂ C`), with kernels. X is simple, with finite-dimensional
  End(X), an exact pairing (X, Y), and an iso Y ≅ X (self-dual).
  - Claim: finrank (X ⊗ X ⟶ 𝟙) ≤ 1.
  - Route: f ↦ tensorRightHomEquiv(f) ≫ λ ≫ (Y ≅ X) is an injective ℂ-linear map into
    End(X), and Schur gives finrank End(X) = 1 (`finrank_endomorphism_simple_eq_one`).
  - Then the image of (X ⊗ X ⟶ 𝟙) under any ℂ-linear Φ has finrank ≤ 1. This holds for any
    linear Φ; faithfulness is not needed.
- **R-dag (definitional).** "F is a dagger functor" in coordinates, on the one morphism used:
  Φ(cup†) = cbar X, where the adjoint of the cup vector X, as a functional on V⊗V, has matrix
  cbar X. This is the defining axiom of a unitary fibre functor (BDV: ϕ is a ∗-homomorphism),
  so it enters as a hypothesis field. It is not provable from anything weaker.
- **Assembly.** P-dag end to end: E = λ·cbar X with λ ≠ 0 and λ ∈ ℝ, using
  `F16qPdag.pdag_of_one_dim` and `lam_real` (restated locally, since probe files are standalone).

## Decision rule

- R-schur PROVEN if the theorem compiles sorry-free under lean-direct with standard axioms.
- R-dag is reported as a definition (the unitary axiom), never as proved.
