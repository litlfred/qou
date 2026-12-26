/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularLines.QPochNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `top_upper_unif`

Lines through `0` along which the state integral converges.

Archimedean step: T3 `top_upper_unif`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

variable {ι : Type*} [Fintype ι]

theorem top_upper_unif {τ₀ : ℂ} (h : 0 < τ₀.im) :
    ∃ Y : ℝ, ∀ᶠ τ in 𝓝 τ₀, ∀ y : ℂ, Y ≤ y.im → Y ≤ (y / τ).im → TopOK τ y := by
  have hτ0' : τ₀ ≠ 0 := by rintro rfl; simp at h
  have h' := dual_im h
  obtain ⟨ρ, r1, r2⟩ := exists_between (max_lt (norm_e_lt h) (norm_e_lt h'))
  have hρ : 0 ≤ ρ := (norm_nonneg _).trans ((le_max_left _ _).trans r1.le)
  have hpi := Real.pi_pos
  have ht : Tendsto (fun t : ℝ => Real.exp (Real.exp (-(2 * Real.pi * t)) * (1 - ρ)⁻¹) - 1) atTop (𝓝 0) := by
    have h1 : Tendsto (fun t : ℝ => Real.exp (-(2 * Real.pi * t))) atTop (𝓝 0) :=
      Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop (by positivity))
    have := ((Real.continuous_exp.tendsto _).comp (h1.mul_const (1 - ρ)⁻¹)).sub_const 1
    simpa using this
  obtain ⟨Y, hY⟩ := (ht.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1 / 5))).exists_forall_of_atTop
  have hsm : ∀ x q : ℂ, ‖q‖ < ρ → max Y 1 ≤ x.im → ‖qPochInf (e x) q - 1‖ < 1 / 5 := fun x q hq hx => by
    refine (qPoch_near (hq.trans r2)).trans_lt (lt_of_le_of_lt ?_ (hY x.im ((le_max_left _ _).trans hx)))
    rw [norm_e]
    have : (1 - ‖q‖)⁻¹ ≤ (1 - ρ)⁻¹ := inv_anti₀ (by linarith) (by linarith)
    gcongr
  have c1 : ContinuousAt (fun τ : ℂ => ‖e τ‖) τ₀ := continuous_e.norm.continuousAt
  have c2 : ContinuousAt (fun τ : ℂ => ‖e (-1 / τ)‖) τ₀ :=
    ContinuousAt.comp (g := fun x => ‖e x‖) continuous_e.norm.continuousAt (continuousAt_const.div continuousAt_id hτ0')
  refine ⟨max Y 1, ?_⟩
  filter_upwards [continuous_im.continuousAt.eventually (lt_mem_nhds h), c1.eventually (gt_mem_nhds ((le_max_left _ _).trans_lt r1)),
    c2.eventually (gt_mem_nhds ((le_max_right _ _).trans_lt r1))] with τ hτ q1 q2 y h1 h2
  have hs : τ ∈ slitPlane := Or.inr hτ.ne'
  have hτ0 := slitPlane_ne_zero hs
  have hY0 : 0 < max Y 1 := lt_max_of_lt_right one_pos
  have hτ' := dual_im hτ
  refine topOK_of_near hs ?_ ?_ ?_
  · rintro ⟨m, n, hm⟩
    have a1 := congrArg im hm
    simp at a1
    have : 0 ≤ (n:ℝ) * τ.im := by positivity
    linarith
  · rintro ⟨m, n, hm⟩
    have : y / τ = (m + 1 : ℕ) * τ⁻¹ + (n + 1 : ℕ) := by
      field_simp; push_cast; linear_combination hm
    rw [this, add_im, ← ofReal_natCast, im_ofReal_mul, natCast_im, add_zero, inv_im] at h2
    have h5 := normSq_pos.2 hτ0
    have : 0 ≤ ((m + 1 : ℕ):ℝ) * (τ.im / normSq τ) := by positivity
    rw [neg_div] at h2; linarith
  · have b1 := hsm y (e τ) q1 h1
    have b2 := hsm (-1 / τ + y / τ) (e (-1 / τ)) q2 (by rw [add_im]; linarith)
    rw [e_add] at b2
    have hP : qPochInf (e y) (e τ) ≠ 0 := fun h0 => by rw [h0, zero_sub, norm_neg, norm_one] at b1; norm_num at b1
    rw [faddeevPhi_eq_div hτ hP]
    set a := qPochInf (e (-1 / τ) * e (y / τ)) (e (-1 / τ))
    set b := qPochInf (e y) (e τ)
    have h3 : 4 / 5 ≤ ‖b‖ := by
      have := norm_sub_norm_le (1:ℂ) (1 - b); rw [norm_one, sub_sub_cancel, norm_sub_rev] at this; linarith
    rw [div_sub_one hP, norm_div, div_le_iff₀ (by linarith)]
    have h4 : ‖a - b‖ ≤ ‖a - 1‖ + ‖b - 1‖ := by
      rw [show a - b = (a - 1) - (b - 1) by ring]; exact norm_sub_le _ _
    linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
