import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.TwistZero

/-!
# `tendsto_vertical`

A step of `RationalTwist`.

Archimedean step: T2 tendsto_vertical
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- A vertical approach lies in every sector. -/
theorem tendsto_vertical {δ : ℝ} (h1 : δ ≤ 1) :
    Tendsto (fun t : ℝ => I * (t : ℂ)) (𝓝[>] 0) (𝓝[sector δ] 0) := by
  refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun t ht => ?_⟩
  · have : Continuous fun t : ℝ => I * (t : ℂ) := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  · have ht' : 0 < t := ht
    refine ⟨by simp [ht'.ne'], ?_⟩
    simp only [norm_mul, norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg ht'.le, I_mul_im,
      ofReal_re]
    exact mul_le_of_le_one_left ht'.le h1

end MathlibExt.PartialTheta
