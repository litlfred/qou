/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StateLine.TopUpper

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `top_strip`

The state integral along a line, and its analyticity in the parameters.

Archimedean step: T3 `top_strip`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

/-- Near any point of the slit plane, `Φ` is near `1` at the top of a closed substrip. -/
theorem top_strip {τ₀ : ℂ} (h : τ₀ ∈ slitPlane) {ε : ℝ} (hε : 0 < ε) : ∃ Y : ℝ, ∀ᶠ τ in 𝓝 τ₀, ∀ y : ℂ, ε ≤ (y / sqrtBranch τ).re →
    (y / sqrtBranch τ).re + ε ≤ (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re → Y ≤ (y / sqrtBranch τ).im → TopOK τ y := by
  obtain ⟨c, hc1, hc2⟩ := exists_lineBelow (sqrtBranch_re_pos h)
  have hb0 := sb_ne h
  have ha : ContinuousAt sqrtBranch τ₀ := (analyticAt_id.cpow analyticAt_const h).continuousAt
  obtain ⟨κ, hκ, hb⟩ := (kernelFamily_faddeev hc1 hc2).bound
  have hc := hc1.1
  set C := κ * ∫ x : ℝ, Real.exp (-(ε * |x|))
  have hlim : Tendsto (fun t : ℝ => C * Real.exp (-(t * c))) atTop (𝓝 0) := by
    simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.atTop_mul_const hc)).const_mul C
  obtain ⟨η, hη, hηε⟩ := Metric.continuousAt_iff.1 (continuous_exp.continuousAt (x := (0:ℂ))) (1/2) (by norm_num)
  obtain ⟨Y, hY⟩ := (hlim.eventually (gt_mem_nhds hη)).exists_forall_of_atTop
  refine ⟨Y, ?_⟩
  filter_upwards [ha.eventually hb, ha.eventually hc1.eventually, (ha.inv₀ hb0).eventually hc2.eventually, isOpen_slitPlane.mem_nhds h]
    with τ k1 k2 k3 hτ y h1 h2 h3
  have h0 : 0 < (y / sqrtBranch τ).re := hε.trans_le h1
  have h0' : (y / sqrtBranch τ).re < (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re := by linarith
  have hne := faddeevPhi_strip_ne_zero hτ h0 h0'
  have nc1 := not_cone_of_re hτ h0
  have nc2 : ¬ LatCone τ (-(1 + τ - y)) := not_cone_of_re hτ (by
    have : (1 + τ - y) / sqrtBranch τ = (sqrtBranch τ)⁻¹ + sqrtBranch τ - y / sqrtBranch τ := by
      have := cone_div hτ 1 1
      push_cast at this; rw [one_mul, one_mul, one_mul] at this
      rw [sub_div, this]
    rw [this, sub_re, add_re]; linarith)
  refine topOK_of_near hτ nc1 nc2 ?_
  unfold faddeevPhi
  rw [extension_strip (sqrtBranch_re_pos hτ) h0 h0', stripValue_eq k2 k3 h0 h0']
  unfold expNegIntegral
  have h4 : ‖faddeevIntegral c (sqrtBranch τ) (y / sqrtBranch τ)‖ ≤ C * Real.exp (-((y / sqrtBranch τ).im * c)) := by
    unfold faddeevIntegral
    refine (norm_integral_le_of_norm_le
      ((RamanujanMaster.integrable_exp_neg_mul_abs hε).const_mul (κ * Real.exp (-((y / sqrtBranch τ).im * c))))
      (Eventually.of_forall fun x => norm_integrand_le (k1 x).1 (k1 x).2 h1 h2 hκ)).trans (le_of_eq ?_)
    rw [integral_const_mul]; ring
  have := @hηε (-faddeevIntegral c (sqrtBranch τ) (y / sqrtBranch τ)) (by
    rw [dist_zero_right, norm_neg]; exact h4.trans_lt (hY _ h3))
  rw [exp_zero, dist_eq_norm] at this
  exact this.le

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
