import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod.BettiMeasureEqInvVanishingPeriod

/-!
# `PhiVanishingCyclePeriod`, step 4 of 5: `phi_equation_iff_four`

Split from `QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiVanishingCyclePeriod.lean`.

Archimedean step: T3 phi_equation_iff_four
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod
open GaussMassPolarSplit HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute

/-- **Φ equation ↔ four vanishing cycles** (`channelCount · radialMass t / t = 2 · 2`). The `G_m`
period cancels (`share_iff_count`). -/
theorem phi_equation_iff_four (g : ℕ) (hg : g ≠ 0) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖vanishingPeriodSum g‖) = leadingCoeff t ↔ g = 4 := by
  have hn : ‖gmPeriod‖ = 2 * π := by
    rw [gmPeriod_eq, norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
      Complex.norm_two, Real.norm_eq_abs, abs_of_pos pi_pos]
  have hP : ‖gmPeriod‖ ≠ 0 := by rw [hn]; positivity
  have hR : radialMass t ≠ 0 := by rw [radialMass_eq t ht]; positivity
  have hnorm : ‖vanishingPeriodSum g‖ = ‖gmPeriod‖ * g := by
    rw [norm_vanishingPeriodSum, hn, QOU.Archimedean.firstBettiP]; ring
  have hlc : leadingCoeff t = t / (‖gmPeriod‖ * radialMass t) := by
    unfold leadingCoeff; rw [gaussMass_angle_radius, angleLength_eq, hn, mul_comm]
  have key : (channelCount : ℝ) * (1 / ‖vanishingPeriodSum g‖) = leadingCoeff t ↔
      (g : ℝ) = channelCount * (radialMass t / t) := by
    rw [channelCount_eq_two, hnorm, hlc]
    exact share_iff_count _ _ _ _ hP (by exact_mod_cast hg) ht.ne' hR
  rw [key, channelCount_eq_two, radialMass_eq t ht]
  have : (2 : ℝ) * (2 * t / t) = 4 := by rw [mul_div_assoc, div_self ht.ne']; norm_num
  rw [this]; exact_mod_cast Iff.rfl

end PhiVanishingCyclePeriod
end QOU.Archimedean
