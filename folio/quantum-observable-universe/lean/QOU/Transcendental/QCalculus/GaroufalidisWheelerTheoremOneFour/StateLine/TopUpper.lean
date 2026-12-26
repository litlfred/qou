/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StateLine.TopOKOfNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `top_upper`

The state integral along a line, and its analyticity in the parameters.

Archimedean step: T3 `top_upper`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

/-- For `τ` in the upper half plane, `Φ` is near `1` where `e(y)` and `e(y/τ)` are small. -/
theorem top_upper {τ : ℂ} (h : 0 < τ.im) : ∃ Y : ℝ, ∀ y : ℂ, Y ≤ y.im → Y ≤ (y / τ).im → TopOK τ y := by
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  have hτ0 := slitPlane_ne_zero hs
  have h' := dual_im h
  have p0 : ∀ q : ℂ, qPochInf 0 q = 1 := fun q => by simp [qPochInf]
  have c1 : ContinuousAt (fun p : ℂ × ℂ => qPochInf (e (-1 / τ) * p.2) (e (-1 / τ)) / qPochInf p.1 (e τ)) (0, 0) := by
    refine ContinuousAt.div ?_ ?_ (by simp [p0])
    · exact ((continuous_qPochInf (norm_e_lt h')).comp (continuous_const.mul continuous_snd)).continuousAt
    · exact ((continuous_qPochInf (norm_e_lt h)).comp continuous_fst).continuousAt
  have c2 : ContinuousAt (fun p : ℂ × ℂ => qPochInf p.1 (e τ)) (0, 0) :=
    ((continuous_qPochInf (norm_e_lt h)).comp continuous_fst).continuousAt
  have e1 := c1.eventually (Metric.closedBall_mem_nhds _ (show (0:ℝ) < 1 / 2 by norm_num))
  have e2 := c2.eventually (isOpen_ne.mem_nhds (show qPochInf (0, (0:ℂ)).1 (e τ) ≠ 0 by simp [p0]))
  obtain ⟨r, hr, hU⟩ := eventually_nhds_iff_ball.1 (e1.and e2)
  have hpi := Real.pi_pos
  obtain ⟨Y, hY0, hY⟩ : ∃ Y > 0, ∀ x : ℂ, Y ≤ x.im → ‖e x‖ < r := by
    have : Tendsto (fun t : ℝ => Real.exp (-(2 * Real.pi * t))) atTop (𝓝 0) :=
      Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop (by positivity))
    obtain ⟨Y, hY⟩ := (this.eventually (gt_mem_nhds hr)).exists_forall_of_atTop
    exact ⟨max Y 1, by positivity, fun x hx => by rw [norm_e]; exact hY _ ((le_max_left _ _).trans hx)⟩
  refine ⟨Y, fun y h1 h2 => ?_⟩
  have hb := hU (e y, e (y / τ)) (by
    rw [mem_ball, Prod.dist_eq, dist_zero_right, dist_zero_right]; exact max_lt (hY _ h1) (hY _ h2))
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
  · rw [faddeevPhi_eq_div h hb.2]
    have := hb.1
    simp only [p0, mul_zero, div_one, dist_eq_norm] at this
    exact this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
