import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.Type6SubSingular

/-!
# The median sum of the Type-6 series

The Borel transform of the asymptotic series has simple poles at `2πi m`. Its two lateral sums
across the imaginary axis are the two halves of Voronoi's formula, so the median sum is the Type-6
function without its singular part.

Archimedean step: T2 isMedianSum_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **The median sum.** -/
theorem isMedianSum_type6 {w : ℂ} (hw : 0 < w.im) :
    IsMedianSum type6Series (π / 2) w (type6 w - type6Singular w) := by
  have h1 : 0 < w.arg := lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h => by
    have := (arg_eq_zero_iff.1 h.symm).2; linarith
  have h2 : w.arg < π := arg_lt_pi_iff.2 (.inr hw.ne')
  have hsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε ∧ ε < w.arg ∧ ε < π - w.arg ∧ ε < π / 2 := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds h1),
      nhdsWithin_le_nhds (Iio_mem_nhds (sub_pos.2 h2)),
      nhdsWithin_le_nhds (Iio_mem_nhds Real.pi_div_two_pos)] with ε e1 e2 e3 e4
      using ⟨e1, e2, e3, e4⟩
  refine ⟨4 * I / π * (w⁻¹ * -dbl (-(I / w))), 4 * I / π * (w⁻¹ * -dbl (I / w)), ?_, ?_, ?_⟩
  · filter_upwards [hsmall] with ε ⟨e1, e2, e3, e4⟩
    have h3 : Real.cos (π / 2 + ε) < 0 := by
      rw [add_comm, Real.cos_add_pi_div_two]
      linarith [Real.sin_pos_of_pos_of_lt_pi e1 (by linarith)]
    have := isBorelLaplaceSum_type6 (θ := π / 2 + ε) hw
      (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩) h3.ne
    rwa [if_neg h3.not_gt] at this
  · filter_upwards [hsmall] with ε ⟨e1, e2, e3, e4⟩
    have h3 : 0 < Real.cos (π / 2 - ε) := by
      rw [Real.cos_pi_div_two_sub]
      exact Real.sin_pos_of_pos_of_lt_pi e1 (by linarith)
    have := isBorelLaplaceSum_type6 (θ := π / 2 - ε) hw
      (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩) h3.ne'
    rwa [if_pos h3] at this
  · rw [type6_sub_singular hw]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
