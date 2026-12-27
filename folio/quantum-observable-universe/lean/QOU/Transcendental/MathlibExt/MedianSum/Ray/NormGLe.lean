import QOU.Transcendental.MathlibExt.MedianSum.Ray.NormFactorLe

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `norm_G_le`

A step of `Ray`.

Archimedean step: T2 norm_G_le
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem norm_G_le {G : ℂ → ℂ} (hG : RayDecay G) {δ : ℝ} (hδ : 0 < δ) :
    ∃ C ε : ℝ, 0 < ε ∧ 0 ≤ C ∧ ∀ ζ : ℂ, δ ≤ Real.sin ζ.im →
      ‖G (exp ζ)‖ ≤ C * Real.exp (-ε * (Real.exp ζ.re + (Real.exp ζ.re)⁻¹)) := by
  obtain ⟨C, ε, hε, h⟩ := hG.decay δ hδ
  refine ⟨|C|, ε, hε, abs_nonneg _, fun ζ hζ => ?_⟩
  have := h (exp ζ) (exp_ne_zero _) (by
    rw [norm_exp, exp_im, mul_comm]; gcongr)
  rw [norm_exp] at this
  exact this.trans (by gcongr; exact le_abs_self C)

end MathlibExt.MedianSum
