import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.IsOpenOpenAnnulus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 3 of 14: `qThetaC_ne_zero_outer`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_ne_zero_outer
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **Non-vanishing propagates outward across one fundamental annulus.**

`θ_P(P²w) = w·θ_P(w)` with `w ≠ 0`, so a zero on `‖z‖ = P²ρ` would force one on
`‖z‖ = ρ`. This is why `qTheta_winding_step`'s single hypothesis — no zero on the
*inner* circle — is enough to make both contours legitimate. -/
theorem qThetaC_ne_zero_outer (P : ℝ) (hP : 1 < P) (ρ : ℝ) (hρ : 0 < ρ)
    (hne : ∀ z : ℂ, ‖z‖ = ρ → qThetaC P z ≠ 0) :
    ∀ z : ℂ, ‖z‖ = P ^ 2 * ρ → qThetaC P z ≠ 0 := by
  have hP0 : (0:ℝ) < P := lt_trans zero_lt_one hP
  have hPC : ((P:ℂ)) ≠ 0 := by exact_mod_cast hP0.ne'
  intro z hz
  set w : ℂ := z / (P:ℂ) ^ (2:ℤ) with hwdef
  have hpow : ((P:ℂ) ^ (2:ℤ)) ≠ 0 := zpow_ne_zero _ hPC
  have hnormpow : ‖((P:ℂ) ^ (2:ℤ))‖ = P ^ 2 := by
    rw [norm_zpow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hP0, zpow_two, pow_two]
  have hwnorm : ‖w‖ = ρ := by
    rw [hwdef, norm_div, hz, hnormpow]
    field_simp
  have hw0 : w ≠ 0 := by
    intro h
    rw [h, norm_zero] at hwnorm
    exact hρ.ne hwnorm
  have hzw : z = (P:ℂ) ^ (2:ℤ) * w := by
    rw [hwdef]
    field_simp
  rw [hzw, qThetaC_functional_equation P hP0 w hw0]
  exact mul_ne_zero hw0 (hne w hwnorm)

end QOU.QBeta.C1Poles
