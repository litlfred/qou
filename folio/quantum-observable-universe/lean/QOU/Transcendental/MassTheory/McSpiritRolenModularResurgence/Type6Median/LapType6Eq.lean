import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.ReDir

/-!
# The median sum of the Type-6 series: `lap_type6_eq`

A step of `Type6Median`.

Archimedean step: T2 lap_type6_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **The lateral sums.** -/
theorem lap_type6_eq {θ : ℝ} {w : ℂ} (hw : 0 < w.im) (h : 0 < Real.cos (θ - w.arg))
    (hθ : Real.cos θ ≠ 0) : lap (kerSum dd aa (dk 1)) θ w =
      w⁻¹ * -dbl (if 0 < Real.cos θ then I / w else -(I / w)) := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  obtain ⟨h1, -⟩ := re_dir θ hw0 h
  rw [(lap_type6 h1 hθ).2]
  congr 1
  have ha := (re_t hw).2
  have h2 : 0 < (I / w * ee θ).re := by
    have : I / w * ee θ = exp (θ * I) / w := by rw [ee_mul]; ring
    rwa [this]
  split_ifs with h3
  · exact tsum_dkLap_lower (norm_ee θ) (by rw [ee_im]; linarith) h2 (.inl ha.ne')
  · have h4 : Real.cos θ < 0 := lt_of_le_of_ne (not_lt.1 h3) hθ
    exact tsum_dkLap_upper (norm_ee θ) (by rw [ee_im]; linarith) h2
      (.inl (by rw [neg_re]; linarith))

end QOU.MassTheory.McSpiritRolenModularResurgence
