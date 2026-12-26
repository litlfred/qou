import QOU.Transcendental.HyperbolicVolume.Edges.MeasurableSetPosFan

set_option autoImplicit false

/-!
# Edge functions of a fan: `lintegral_closedFan`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `lintegral_closedFan`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- `∫ h` over a closed fan of half-angle `θ < π/2` is `Л(θ)`. -/
theorem lintegral_closedFan {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hθ : θ < π / 2) :
    ∫⁻ w in closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) := by
  have hc : (R : ℂ) * exp ((α + θ : ℝ) * I) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast hR.ne') (Complex.exp_ne_zero _)
  rw [closedFan_eq_image hR h0 hθ, lintegral_image_affine o _ hc (measurableSet_fanTri θ)]
  have : ∀ u, ENNReal.ofReal (normSq ((R : ℂ) * exp ((α + θ : ℝ) * I)))
      * heightDensity o R (o + (R * exp ((α + θ : ℝ) * I)) * u) = shadowDensity u := by
    intro u
    have := normSq_mul_heightDensity o ((R : ℂ) * exp ((α + θ : ℝ) * I)) u hc
    rwa [norm_R_exp hR] at this
  simp only [this]
  exact lintegral_fanTri h0 hθ

end QOU.HyperbolicVolume
