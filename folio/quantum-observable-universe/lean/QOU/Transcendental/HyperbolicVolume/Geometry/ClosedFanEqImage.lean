import QOU.Transcendental.HyperbolicVolume.Geometry.MemClosedFanImageIff

set_option autoImplicit false

/-!
# Plane geometry of fans: `closedFan_eq_image`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Geometry`.

Archimedean step: T3 `closedFan_eq_image`
-/

open MeasureTheory Set Complex
open scoped Real ComplexConjugate

namespace QOU.HyperbolicVolume

theorem closedFan_eq_image {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hθ : θ < π / 2) :
    closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I))
      = (fun u => o + (R * exp ((α + θ : ℝ) * I)) * u) '' fanTri θ := by
  have hc : (R : ℂ) * exp ((α + θ : ℝ) * I) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast hR.ne') (Complex.exp_ne_zero _)
  ext w
  constructor
  · intro hw
    refine ⟨(w - o) / (R * exp ((α + θ : ℝ) * I)), ?_, ?_⟩
    · rw [← mem_closedFan_image_iff hR h0 hθ (α := α)]
      rwa [mul_div_cancel₀ _ hc, add_sub_cancel]
    · simp only; rw [mul_div_cancel₀ _ hc, add_sub_cancel]
  · rintro ⟨u, hu, rfl⟩
    exact (mem_closedFan_image_iff hR h0 hθ u).mpr hu

end QOU.HyperbolicVolume
