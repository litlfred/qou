import QOU.Transcendental.MassTheory.FigureEightConeVolume.ConeVolumeDeriv
import QOU.Transcendental.BraidKnotOctonion.Clausen.ContinuousCl2
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2TwoPiSub
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The figure-eight cone volume as an integral of the longitude length

Archimedean step: T3 `integral_coneLength`
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeVolume

open Real ClausenFunctionMathlibFiller

/-- For `0 ≤ α ≤ 2π/3`, `∫_α^{2π/3} ℓ(θ) dθ = Cl₂(ψ+α) + Cl₂(ψ−α)` with `cos ψ = cos α − 1/2`. -/
theorem integral_coneLength {α : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ 2 * π / 3) :
    ∫ θ in α..(2 * π / 3), coneLength θ = coneVolume α := by
  have hπ := pi_pos
  have hangle : Continuous coneAngle :=
    continuous_arccos.comp (continuous_cos.sub continuous_const)
  have hvol : Continuous coneVolume :=
    (QOU.Knot.continuous_Cl_2.comp (hangle.add continuous_id)).add
      (QOU.Knot.continuous_Cl_2.comp (hangle.sub continuous_id))
  have hint : IntervalIntegrable coneLength MeasureTheory.volume α (2 * π / 3) := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le h1]
    refine ContinuousOn.log (by fun_prop) fun θ hθ => ?_
    have hlow : -(1 / 2 : ℝ) ≤ cos θ := by
      have h := cos_le_cos_of_nonneg_of_le_pi (h0.trans hθ.1) (by linarith : 2 * π / 3 ≤ π) hθ.2
      have h' : cos (2 * π / 3) = -(1 / 2) := by
        rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three]
      linarith
    have hc : 1 ≤ 1 + cos θ - cos (2 * θ) := by
      rw [cos_two_mul]
      nlinarith [mul_nonneg (sub_nonneg.mpr (cos_le_one θ)) (by linarith : 0 ≤ 2 * cos θ + 1)]
    have := sqrt_nonneg ((1 + cos θ - cos (2 * θ)) ^ 2 - 1)
    linarith
  have hneg : ∫ θ in α..(2 * π / 3), -coneLength θ = coneVolume (2 * π / 3) - coneVolume α :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le h1 hvol.continuousOn
      (fun θ hθ => hasDerivAt_coneVolume (h0.trans_lt hθ.1) hθ.2) hint.neg
  have hend : coneVolume (2 * π / 3) = 0 := by
    have ha : coneAngle (2 * π / 3) = π := by
      unfold coneAngle
      rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three,
        show -(1 / 2 : ℝ) - 1 / 2 = -1 by ring, arccos_neg_one]
    unfold coneVolume
    rw [ha, show π + 2 * π / 3 = 2 * π - (π - 2 * π / 3) by ring, QOU.Knot.Cl_2_two_pi_sub]
    ring
  rw [intervalIntegral.integral_neg, hend] at hneg
  linarith

end QOU.Mass.FigureEightConeVolume
