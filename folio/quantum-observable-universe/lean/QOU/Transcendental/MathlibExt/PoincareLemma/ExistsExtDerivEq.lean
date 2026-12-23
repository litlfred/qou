import QOU.Transcendental.MathlibExt.PoincareLemma.ConeExtDerivZero

/-!
# The Poincaré lemma on an open star-shaped set, step 17 of 18: `exists_extDeriv_eq`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.exists_extDeriv_eq`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

variable [CompleteSpace F]

/-- **Poincaré lemma.** On an open star-shaped set, a closed form of class `Cᵐ`, `m ≥ 1`, of
positive degree is the exterior derivative of a form of class `Cᵐ`. -/
theorem exists_extDeriv_eq (hU : IsOpen U) (hp : StarConvex ℝ p U) {m : ℕ∞} (hm : 1 ≤ m)
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ m η U)
    (hd : ∀ x ∈ U, extDeriv η x = 0) :
    ∃ ζ : E → E [⋀^Fin n]→L[ℝ] F, ContDiffOn ℝ m ζ U ∧ ∀ x ∈ U, extDeriv ζ x = η x := by
  refine ⟨cone p η, contDiffOn_cone hU hp hη, fun x hx => ?_⟩
  have h := extDeriv_cone_add hU hp (hη.of_le (by exact_mod_cast hm)) hx
  have h₀ : cone p (extDeriv η) x = 0 := by
    refine (intervalIntegral.integral_congr (g := fun _ => 0) fun t ht => ?_).trans
      intervalIntegral.integral_zero
    rw [uIcc_of_le zero_le_one] at ht
    simp only [coneIntegrand]
    rw [hd _ (ray_mem hp hx ht)]
    simp
  rwa [h₀, add_zero] at h

end MathlibExt.Poincare
