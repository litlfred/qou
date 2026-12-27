import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.LapDkTerm

/-!
# The median sum of the Type-6 series: `lap_type6`

A step of `Type6Median`.

Archimedean step: T2 lap_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **A Borel–Laplace integral of the series, as a divisor sum.** -/
theorem lap_type6 {θ : ℝ} {w : ℂ} (hw : 0 < (exp (θ * I) / w).re) (hθ : Real.cos θ ≠ 0) :
    IntegrableOn (lapIntg (kerSum dd aa (dk 1)) θ w) (Ioi 0) ∧
      lap (kerSum dd aa (dk 1)) θ w =
        w⁻¹ * ∑' m : ℕ, dd m * dkLap (ee θ) (2 * π * m * (I / w)) := by
  have h2 : (ee θ).im ≠ 0 := by rw [ee_im]; exact neg_ne_zero.2 hθ
  obtain ⟨h3, h4⟩ := hasSum_lap_kerSum (R := dk 1) (ℓ := 1) (C := 2 / |(ee θ).im|) (by simp [dd])
    Real.two_pi_pos hdd hw (fun t ht => norm_dk_le (norm_ee θ) h2 1 ht)
    (continuous_dk (norm_ee θ) h2 1).continuousOn (fun t _ =>
      ((analyticAt_ray hθ t).continuousAt.comp (f := fun t : ℝ => (t : ℂ) * exp (θ * I))
        (by fun_prop)).continuousWithinAt)
  refine ⟨h3, ?_⟩
  simp only [lap_dk_term] at h4
  rw [← tsum_mul_left]
  exact h4.tsum_eq.symm

end QOU.MassTheory.McSpiritRolenModularResurgence
