/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic

/-!
# A source constrained on one vector only solves every field equation

If a symmetric tensor is required to satisfy only one equation, its value on `(K, K)`, then it
can be chosen to solve any field equation whose left side has that value.
-/

set_option autoImplicit false

namespace QOU.GravitySpacetime.FreeFibreSource

variable {R M : Type*} [CommRing R]

/-- **A source restricted only on the fibre absorbs every field equation.** Let `G`, `g`, `T`
be symmetric with `g(K, K) = T(K, K) = 0`, and `θ(K) = 0`. For every unit `κ` and all `Λ`, `L`
the combination `S = κ⁻¹ (G + Λ g - L θ ⊗ θ) - T` is symmetric and has `κ S(K, K) = G(K, K)`, and
the equation `G + Λ g = κ (T + S)` holds if and only if `L θ ⊗ θ = 0`. `S` is a combination of
`G`, `g`, `T` and `θ ⊗ θ`, so it is bilinear when they are. -/
theorem exists_source {G g T : M → M → R} (hG : ∀ x y, G x y = G y x)
    (hg : ∀ x y, g x y = g y x) (hT : ∀ x y, T x y = T y x) {θ : M → R} {K : M}
    (hgK : g K K = 0) (hTK : T K K = 0) (hθK : θ K = 0) {κ ι : R} (hκ : κ * ι = 1) (Λ L : R) :
    ∃ S : M → M → R,
      (∀ x y, S x y = ι * (G x y + Λ * g x y - L * (θ x * θ y)) - T x y) ∧
      (∀ x y, S x y = S y x) ∧ κ * S K K = G K K ∧
      ((∀ x y, G x y + Λ * g x y = κ * (T x y + S x y)) ↔ ∀ x y, L * (θ x * θ y) = 0) := by
  refine ⟨_, fun _ _ => rfl, fun x y => ?_, ?_, ?_⟩
  · simp only [hG x y, hg x y, hT x y, mul_comm (θ x)]
  · rw [hgK, hTK, hθK]; linear_combination (G K K) * hκ
  · refine forall₂_congr fun x y => ⟨fun h => ?_, fun h => ?_⟩
    · linear_combination h + (G x y + Λ * g x y - L * (θ x * θ y)) * hκ
    · linear_combination h - (G x y + Λ * g x y - L * (θ x * θ y)) * hκ

end QOU.GravitySpacetime.FreeFibreSource
