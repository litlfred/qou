import QOU.Transcendental.HyperbolicVolume.Triangle.Cl2Nonneg

set_option autoImplicit false

/-!
# The volume over a triangle: `edge_contribution`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `edge_contribution`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- **One edge.** The positive fan minus the negative fan of an arc `2θ ∈ (0, 2π)` contributes
`Л(θ) = Cl₂(2θ)/2`, in every case: acute (`θ < π/2`), right, and obtuse (`Л(π − θ) = −Л(θ)`). -/
theorem edge_contribution {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hπ : θ < π) :
    (∫⁻ w in posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w) ≠ ⊤ ∧
    (∫⁻ w in negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w) ≠ ⊤ ∧
    (∫⁻ w in posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w).toReal
      - (∫⁻ w in negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w).toReal
      = ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2 := by
  rw [lintegral_posFan hR h0 hπ, lintegral_negFan hR h0 hπ]
  refine ⟨by split_ifs <;> simp, by split_ifs <;> simp, ?_⟩
  rcases lt_trichotomy θ (π / 2) with h | h | h
  · rw [if_pos h, if_neg (by linarith), ENNReal.toReal_ofReal
      (div_nonneg (Cl_2_nonneg (by linarith) (by linarith)) (by norm_num))]
    simp
  · rw [if_neg (by linarith), if_neg (by linarith), h, show 2 * (π / 2) = π by ring,
      ClausenFunctionMathlibFiller.Cl_2_pi]
    simp
  · rw [if_neg (by linarith), if_pos h, ENNReal.toReal_ofReal
      (div_nonneg (Cl_2_nonneg (by linarith) (by linarith)) (by norm_num))]
    rw [show 2 * (π - θ) = 2 * π - 2 * θ by ring, QOU.Knot.Cl_2_two_pi_sub]
    simp; ring

end QOU.HyperbolicVolume
