import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.LinearCombination

/-!
# Descent of the braid integrand without commutativity (bean `qou-m2tr`)

`prop:descended-counted-once` needs the integrand tower to descend:
`𝔡_{n+1}(α^{(n+1)}) = α^{(n)}`, where on endomorphisms `𝔡(X) = r ∘ X ∘ ℓ`. `lem:descent` step 2
proves this for commutative `A` through the Hopf structure of `T(A)`. For the braid integrand it
needs much less: `α^{(n+1)} = ρ^{(n+1)}(β)` on `A_{n+1}^{⊗k}` and `α^{(n)} = ρ^{(n)}(β)` on
`A_n^{⊗k}` are intertwined by `L = ℓ^{⊗k}` (naturality of the braiding,
`prop:jet-prolongation` / braid-lifting compatibility), and `R = r^{⊗k}` is a left inverse of `L`.

* `descends_of_intertwines`: `R ∘ L = id` and `X ∘ L = L ∘ Y` give `R ∘ X ∘ L = Y`.
* `descends_mul`: intertwiners compose, so the integrand of a product of braid generators descends
  once each generator does.

No commutativity of `A`, no Hopf structure: only that `ℓ, r` are morphisms with `r ∘ ℓ = id` and
that the braiding is natural, which hold in any braided `C`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.Descent.Naturality

variable {R : Type*} [CommRing R] {M N : Type*} [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N]

theorem descends_of_intertwines (L : M →ₗ[R] N) (Rt : N →ₗ[R] M)
    (hRL : Rt ∘ₗ L = LinearMap.id) (X : N →ₗ[R] N) (Y : M →ₗ[R] M)
    (hX : X ∘ₗ L = L ∘ₗ Y) :
    Rt ∘ₗ X ∘ₗ L = Y := by
  rw [hX, ← LinearMap.comp_assoc, hRL, LinearMap.id_comp]

theorem descends_mul (L : M →ₗ[R] N) (X₁ X₂ : N →ₗ[R] N) (Y₁ Y₂ : M →ₗ[R] M)
    (h₁ : X₁ ∘ₗ L = L ∘ₗ Y₁) (h₂ : X₂ ∘ₗ L = L ∘ₗ Y₂) :
    (X₁ ∘ₗ X₂) ∘ₗ L = L ∘ₗ (Y₁ ∘ₗ Y₂) := by
  rw [LinearMap.comp_assoc, h₂, ← LinearMap.comp_assoc, h₁, LinearMap.comp_assoc]

end QOU.Descent.Naturality
