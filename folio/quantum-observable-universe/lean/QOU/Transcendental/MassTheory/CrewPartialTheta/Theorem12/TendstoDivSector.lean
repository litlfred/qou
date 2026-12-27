import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem12.RadialOfVertical

/-!
# Resurgence of partial theta series: Theorem 1.2: `tendsto_div_sector`

A step of `Theorem12`.

Archimedean step: T2 tendsto_div_sector
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- Division by a positive integer preserves the sectors. -/
theorem tendsto_div_sector {k : ℕ} (hk : 0 < k) (δ : ℝ) :
    Tendsto (fun u : ℂ => u / k) (𝓝[sector δ] 0) (𝓝[sector δ] 0) := by
  have h4 : (0 : ℝ) < (k : ℝ)⁻¹ := inv_pos.2 (by exact_mod_cast hk)
  have e : ∀ u : ℂ, u / k = (((k : ℝ)⁻¹ : ℝ) : ℂ) * u := fun u => by
    push_cast; rw [div_eq_inv_mul]
  refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun u hu => ?_⟩
  · have : Continuous fun u : ℂ => u / k := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  · rw [e]
    refine ⟨mul_ne_zero (by exact_mod_cast h4.ne') hu.1, ?_⟩
    rw [norm_mul, im_ofReal_mul, Complex.norm_real, Real.norm_of_nonneg h4.le]
    have := mul_le_mul_of_nonneg_left hu.2 h4.le
    linarith

end QOU.MassTheory.CrewPartialTheta
