/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic

/-!
# A source constrained on one vector only solves every field equation

If a symmetric tensor is required to satisfy only one equation, its value on `(K, K)`, then it
can be chosen to solve any field equation whose left side has that value.
-/

set_option autoImplicit false

namespace QOU.GravitySpacetime.FreeFibreSource

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The rank-one form `θ ⊗ θ`. -/
def sq (θ : M →ₗ[R] R) : LinearMap.BilinForm R M := (LinearMap.mul R R).compl₁₂ θ θ

@[simp] theorem sq_apply (θ : M →ₗ[R] R) (x y : M) : sq θ x y = θ x * θ y := rfl

/-- **A source restricted only on the fibre absorbs every field equation.** Let `G`, `g`, `T`
be symmetric forms with `g(K, K) = T(K, K) = 0`, and `θ` a linear form with `θ(K) = 0`. For
every unit `κ`, every `Λ` and every scalar `L` there is a symmetric form `S` with
`κ S(K, K) = G(K, K)` for which the equation `G + Λ g = κ (T + S)` holds if and only if
`L θ ⊗ θ = 0`. -/
theorem exists_source (G g T : LinearMap.BilinForm R M) (hG : G.IsSymm) (hg : g.IsSymm)
    (hT : T.IsSymm) (θ : M →ₗ[R] R) (K : M) (hgK : g K K = 0) (hTK : T K K = 0)
    (hθK : θ K = 0) (κ : Rˣ) (Λ L : R) :
    ∃ S : LinearMap.BilinForm R M, S.IsSymm ∧ (κ : R) * S K K = G K K ∧
      (G + Λ • g = (κ : R) • (T + S) ↔ L • sq θ = 0) := by
  refine ⟨(↑κ⁻¹ : R) • (G + Λ • g - L • sq θ) - T, ?_, ?_, ?_⟩
  · refine ⟨fun x y => ?_⟩
    have h1 : G x y = G y x := hG.eq x y
    have h2 : g x y = g y x := hg.eq x y
    have h3 : T x y = T y x := hT.eq x y
    simp [h1, h2, h3, mul_comm (θ x)]
  · have : κ.1 * (κ⁻¹.1 * G K K) = G K K := Units.mul_inv_cancel_left κ _
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.add_apply, smul_eq_mul, sq_apply, hgK, hTK, hθK, mul_zero, add_zero, sub_zero]
    exact this
  · have e : ∀ x y, ((κ : R) • (T + ((↑κ⁻¹ : R) • (G + Λ • g - L • sq θ) - T))) x y
        = (G + Λ • g) x y - (L • sq θ) x y := fun x y => by
      have := Units.mul_inv_cancel_left κ (G x y + Λ * g x y - L * (θ x * θ y))
      simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.add_apply, smul_eq_mul,
        sq_apply]
      linear_combination this
    constructor
    · intro h
      ext x y
      have := congrArg (fun B : LinearMap.BilinForm R M => B x y) h
      simp only [e] at this
      exact sub_eq_self.1 this.symm
    · intro h
      ext x y
      rw [e, h]; simp

/-- If some vector has `θ(ξ) = 1`, the equation holds if and only if `L = 0`. -/
theorem smul_sq_eq_zero_iff (θ : M →ₗ[R] R) {ξ : M} (hξ : θ ξ = 1) (L : R) :
    L • sq θ = 0 ↔ L = 0 := by
  constructor
  · intro h
    have := congrArg (fun B : LinearMap.BilinForm R M => B ξ ξ) h
    simpa [hξ] using this
  · rintro rfl; simp

end QOU.GravitySpacetime.FreeFibreSource
