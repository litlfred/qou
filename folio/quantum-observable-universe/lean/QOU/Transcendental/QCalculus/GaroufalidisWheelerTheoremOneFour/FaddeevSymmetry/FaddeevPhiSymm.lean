/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.ExtensionStrip

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_symm`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `faddeevPhi_symm`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

/-- **Symmetry** under exchange of the two periods. -/
theorem faddeevPhi_symm {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (-y)) : faddeevPhi (y / τ) τ⁻¹ = faddeevPhi y τ := by
  have hτ := slitPlane_ne_zero h
  have hb := sqrtBranch_re_pos h
  have hi := inv_sb_re_pos h
  have hb0 := sb_ne h
  have hc : ∀ y, LatCone τ⁻¹ (-(y / τ)) → LatCone τ (-y) := fun y ⟨m, n, hm⟩ => ⟨n, m, by
    field_simp at hm; linear_combination hm⟩
  let U : Set ℂ := {y | LatCone τ (-y)}ᶜ
  have hUc : IsPreconnected U := isPreconnected_compl_countable (cone_neg_countable τ)
  have hUo : IsOpen U := (isOpen_not_cone h).preimage continuous_neg
  have a1 : AnalyticOnNhd ℂ (fun y => faddeevPhi y τ) U := fun y hy =>
    (analyticAt_faddeevPhi h hy).comp_of_eq (f := fun y : ℂ => (y, τ)) (analyticAt_id.prod analyticAt_const) rfl
  have a2 : AnalyticOnNhd ℂ (fun y => faddeevPhi (y / τ) τ⁻¹) U := fun y hy =>
    (analyticAt_faddeevPhi (inv_slit h) fun rawIntegrand => hy (hc y rawIntegrand)).comp_of_eq (f := fun y : ℂ => (y / τ, τ⁻¹))
      ((analyticAt_id.div analyticAt_const hτ).prod analyticAt_const) rfl
  -- agreement in the strip
  have hs : ∀ w : ℂ, 0 < w.re → w.re < (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re →
      extension (sqrtBranch τ)⁻¹ w = extension (sqrtBranch τ) w := fun w h0 h1 => by
    rw [extension_strip hi h0 (by rwa [inv_inv, add_comm]), extension_strip hb h0 h1]
    obtain ⟨c, hc1, hc2⟩ := exists_lineBelow hb
    rw [stripValue_eq hc2 (by rwa [inv_inv]) h0 (by rwa [inv_inv, add_comm]), stripValue_eq hc1 hc2 h0 h1, expNegIntegral_inv]
  let w₀ : ℂ := (sqrtBranch τ + (sqrtBranch τ)⁻¹) / 2
  have hw : 0 < w₀.re ∧ w₀.re < (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re := by
    have : w₀.re = ((sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re) / 2 := by simp [w₀]
    rw [this]; constructor <;> linarith
  have hS : IsOpen {y : ℂ | 0 < (y / sqrtBranch τ).re ∧ (y / sqrtBranch τ).re < (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re} := by
    have hc : Continuous fun y : ℂ => (y / sqrtBranch τ).re := by fun_prop
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hy₀ : (w₀ * sqrtBranch τ) / sqrtBranch τ = w₀ := mul_div_cancel_right₀ _ hb0
  have hu : w₀ * sqrtBranch τ ∈ U := by
    rintro ⟨m, n, hm⟩
    have h1 : ((-(w₀ * sqrtBranch τ)) / sqrtBranch τ : ℂ).re = -w₀.re := by rw [neg_div, hy₀, neg_re]
    rw [hm, cone_div h, add_re, ← ofReal_natCast, ← ofReal_natCast, re_ofReal_mul, re_ofReal_mul] at h1
    have : 0 ≤ (m:ℝ) * ((sqrtBranch τ)⁻¹).re + n * (sqrtBranch τ).re := by positivity
    linarith [hw.1]
  refine (a2.eqOn_of_preconnected_of_eventuallyEq a1 hUc hu ?_) hy
  filter_upwards [hS.mem_nhds (show w₀ * sqrtBranch τ ∈ _ by simp only [mem_setOf_eq, hy₀]; exact hw)] with y hy
  unfold faddeevPhi
  rw [sb_inv h, ← hs _ hy.1 hy.2]
  congr 1; nth_rw 1 [← sqrtBranch_mul_self τ]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
