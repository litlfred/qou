/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.RayStart
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.ScaleEqs
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.TendstoScale
import QOU.Transcendental.MathlibExt.SchlafliBessel.AbsBesselJLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnCubicWeight

/-!
# `johanssonTailBound`

Part of the proof of Johansson's Lemma 3.9: the lemma itself. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `johanssonTailBound`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry MeasureTheory Set

/-- **(3.41)**. -/
theorem johanssonTailBound {M₀ : ℝ} (hM : 0 < M₀) : JohanssonTailBound M₀ := by
  obtain ⟨K, hK, hb⟩ : ∃ K : ℝ, 0 ≤ K ∧ ∀ h ν x : ℝ, 0 < h → h ≤ 1 → 0 ≤ ν → 0 ≤ x →
      2 / h ^ 3 * cosh x - ν ≤ M₀ / h →
      |besselJ ν (2 / h ^ 3)| ≤ h * K * exp (-(ν * x - 2 / h ^ 3 * sinh x)) :=
    ⟨(∫ v in Ioi (0 : ℝ), cubicWeight M₀ v) + 1,
      add_nonneg (integral_nonneg fun v => (exp_pos _).le) zero_le_one,
      fun h ν x h1 h2 h3 h4 h5 => abs_besselJ_le h1 h2 h3 h4 h5⟩
  have hev : ∀ᶠ α : ℝ in atTop, 0 < α ∧ α ^ (-(1 / 6 : ℝ)) ≤ 1 ∧
      (α ^ (-(1 / 6 : ℝ))) ^ 2 * M₀ ≤ 2 := by
    have h1 : ∀ᶠ h : ℝ in 𝓝[>] 0, h < 1 ∧ h ^ 2 * M₀ < 2 := by
      have : Tendsto (fun h : ℝ => h ^ 2 * M₀) (𝓝 0) (𝓝 (0 ^ 2 * M₀)) :=
        ((continuous_pow 2).mul continuous_const).tendsto 0
      exact ((gt_mem_nhds one_pos).and
        (this.eventually (gt_mem_nhds (by simp)))).filter_mono nhdsWithin_le_nhds
    filter_upwards [eventually_gt_atTop 0, tendsto_scale.eventually h1] with α h2 h3
    exact ⟨h2, h3.1.le, h3.2.le⟩
  obtain ⟨α₀, hα₀⟩ := eventually_atTop.1 hev
  refine ⟨K * exp (1 / 4 * √M₀ * M₀), α₀, fun α hα ξ hξ => ?_⟩
  obtain ⟨h0, h1, h2⟩ := hα₀ α hα
  obtain ⟨e1, e2, e3⟩ := scale_eqs h0 ξ
  rw [e3, e2, e1]
  have hh : 0 < α ^ (-(1 / 6 : ℝ)) := rpow_pos_of_pos h0 _
  generalize α ^ (-(1 / 6 : ℝ)) = h at h1 h2 hh ⊢
  have hν : 0 ≤ 2 / h ^ 3 + ξ / h := by
    rw [show 2 / h ^ 3 + ξ / h = (2 + h ^ 2 * ξ) / h ^ 3 by field_simp]
    refine div_nonneg ?_ (by positivity)
    nlinarith [mul_le_mul_of_nonneg_left hξ (sq_nonneg h)]
  have hE : 1 ≤ exp (1 / 4 * √M₀ * M₀) := one_le_exp (by positivity)
  rcases le_total 0 ξ with hξ0 | hξ0
  · obtain ⟨h3, h4⟩ := ray_start hh hξ0
    have hm0 : 0 ≤ min (1 / 4 * h⁻¹) (|ξ| ^ (1 / 2 : ℝ)) := le_min (by positivity) (by positivity)
    generalize min (1 / 4 * h⁻¹) (|ξ| ^ (1 / 2 : ℝ)) = m at h3 h4 hm0 ⊢
    refine (hb h _ (h * m / 2) hh h1 hν (by positivity) (h3.trans (by positivity))).trans ?_
    have h5 : exp (-((2 / h ^ 3 + ξ / h) * (h * m / 2) - 2 / h ^ 3 * sinh (h * m / 2))) ≤
        exp (-(1 / 4) * m * |ξ|) := exp_le_exp.2 (by linarith)
    calc _ ≤ h * K * exp (-(1 / 4) * m * |ξ|) := mul_le_mul_of_nonneg_left h5 (by positivity)
      _ ≤ (K * h) * exp (-(1 / 4) * m * |ξ|) * exp (1 / 4 * √M₀ * M₀) := by
          rw [mul_comm h K]; exact le_mul_of_one_le_right (by positivity) hE
      _ = _ := by ring
  · refine (hb h _ 0 hh h1 hν le_rfl ?_).trans ?_
    · rw [cosh_zero, mul_one, sub_add_cancel_left, ← neg_div]
      exact div_le_div_of_nonneg_right (by linarith) hh.le
    · have h3 : min (1 / 4 * h⁻¹) (|ξ| ^ (1 / 2 : ℝ)) * |ξ| ≤ √M₀ * M₀ := by
        have hab : |ξ| ≤ M₀ := by rw [abs_of_nonpos hξ0]; linarith
        refine mul_le_mul ((min_le_right _ _).trans ?_) hab (abs_nonneg _) (sqrt_nonneg _)
        rw [← sqrt_eq_rpow]
        exact sqrt_le_sqrt hab
      have h4 : 1 ≤ exp (1 / 4 * √M₀ * M₀) *
          exp (-(1 / 4) * min (1 / 4 * h⁻¹) (|ξ| ^ (1 / 2 : ℝ)) * |ξ|) := by
        rw [← exp_add]
        exact one_le_exp (by linarith)
      rw [mul_zero, sinh_zero, mul_zero, sub_zero, neg_zero, exp_zero, mul_one]
      calc h * K ≤ h * K * _ := le_mul_of_one_le_right (by positivity) h4
        _ = _ := by ring

end QOU.BraidsAndKnots.JohanssonBesselEdge
