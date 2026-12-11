import QOU.Core.KowalskiWeylIndependence
import QOU.Transcendental.Zeta.KowalskiWeylAngles

/-!
# Independent Frobenius angles from a full Weyl Galois action

Archimedean step: T2 `angles_independent_of_weyl` (the algebraic core of
`QOU.Core.KowalskiWeylIndependence` composed with the unit-circle translation
`QOU.Transcendental.Zeta.KowalskiWeylAngles.angles_rational_independent`).

A ring `R` with the `W(C_g)` automorphisms, embedded in `ℂ` with `βⱼ ↦ e^{2iθⱼ}`, has
`1, θ₁/π, …, θ_g/π` linearly independent over `ℚ`. The embedding step uses the algebraic
lemma `isOfFinOrder_of_unitsMap` (an injective ring hom reflects roots of unity).

Sorry-free. No measured value enters.
-/

namespace QOU.Transcendental.Zeta.KowalskiWeylAngles

open Complex QOU.Core.KowalskiWeylIndependence

/-- **Composition.** Let `R` carry the `W(C_g)` automorphisms (e.g. `R` is the splitting field
of `L(T)` with Galois group `W(C_g)`), let `q` not be a root of unity, let some `βᵢ` not be a
root of unity, and embed `R ↪ ℂ` with `βⱼ ↦ e^{2iθⱼ}`. Then `1, θ₁/π, …, θ_g/π` are
`ℚ`-linearly independent. -/
theorem angles_independent_of_weyl {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    {q : Rˣ} {α : ι → Rˣ}
    (flips : ∀ i, Nonempty (SymplecticFlip q α i))
    (perm : ∀ i j : ι, ∃ π : Equiv.Perm ι, π i = j ∧ Nonempty (RootPermutation q α π))
    (hq : ¬ IsOfFinOrder q) (hβ : ∃ i, ¬ IsOfFinOrder (beta q α i))
    (φ : R →+* ℂ) (hφ : Function.Injective φ) (θ : ι → ℝ)
    (hθ : ∀ j, φ (beta q α j : R) = Complex.exp ((2 * θ j : ℝ) * I))
    (n : ι → ℤ) (r : ℚ) (hr : ∑ j, (n j : ℝ) * θ j = r * Real.pi) : n = 0 := by
  refine angles_rational_independent θ (fun n h => ?_) n r hr
  have heq : (∏ j, expUnit (2 * θ j) ^ n j)
      = Units.map (φ : R →* ℂ) (∏ j, beta q α j ^ n j) := by
    rw [map_prod]
    refine Finset.prod_congr rfl (fun j _ => ?_)
    rw [map_zpow]
    congr 1
    exact Units.ext (by simp [show ((expUnit (2 * θ j) : ℂˣ) : ℂ) = Complex.exp ((2 * θ j : ℝ) * I) from rfl, hθ j])
  rw [heq] at h
  exact beta_independent flips perm hq hβ n (isOfFinOrder_of_unitsMap φ hφ h)

end QOU.Transcendental.Zeta.KowalskiWeylAngles
