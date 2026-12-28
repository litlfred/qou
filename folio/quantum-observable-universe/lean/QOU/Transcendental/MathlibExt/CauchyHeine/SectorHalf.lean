import Mathlib.Analysis.Complex.RemovableSingularity
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorCauchy
import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The half disc

One step of the chain in `CauchyHeine.lean`.

Let `g` be bounded and holomorphic on the left half disc. For `0 < t < r` the integral of `g/(τ + t)`
over its boundary is `g(−t)` times the integral of `1/(τ + t)`.

*Why.* The difference quotient of `g` at `−t` is bounded and holomorphic.

Archimedean step: T3 sectorBdry_half
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **Cauchy's formula on the half disc**, up to the integral of `1/(τ + t)`. -/
theorem sectorBdry_half {r t C : ℝ} {gL : ℂ → ℂ} (ht : 0 < t) (htr : t < r)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ gL τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖gL τ‖ ≤ C) :
    sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => gL τ / (τ + t)) =
      gL (-(t : ℂ)) * sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => 1 / (τ + t)) := by
  have hr : 0 < r := ht.trans htr
  have hpi := Real.pi_pos
  have pn : ∀ ρ ∈ Ioc 0 r, ∀ θ : ℝ, ‖(ρ : ℂ) * exp (θ * I)‖ = ρ := fun ρ hρ θ => by
    rw [norm_mul, norm_exp_ofReal_mul_I, norm_real, Real.norm_of_nonneg hρ.1.le, mul_one]
  have p0 : ∀ ρ ∈ Ioc 0 r, ∀ θ : ℝ, (ρ : ℂ) * exp (θ * I) ≠ 0 := fun ρ hρ θ => by
    rw [← norm_pos_iff, pn ρ hρ]; exact hρ.1
  have pre : ∀ ρ θ : ℝ, ((ρ : ℂ) * exp (θ * I)).re = ρ * Real.cos θ := fun ρ θ => by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  have reL : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc (Real.pi / 2) (3 * Real.pi / 2),
      ((ρ : ℂ) * exp (θ * I)).re ≤ 0 := fun ρ hρ θ hθ => by
    rw [pre]
    exact mul_nonpos_of_nonneg_of_nonpos hρ.1.le
      (Real.cos_nonpos_of_pi_div_two_le_of_le hθ.1 (by linarith [hθ.2]))
  -- the half disc
  set z : ℂ := -(t : ℂ)
  have hz0 : z ≠ 0 := by simp only [z]; exact neg_ne_zero.2 (by exact_mod_cast ht.ne')
  have hzn : ‖z‖ = t := by simp only [z]; rw [norm_neg, norm_real, Real.norm_of_nonneg ht.le]
  have sub : ∀ τ : ℂ, τ + t = τ - z := fun τ => by simp only [z]; ring
  let s : Set ℂ := {τ | τ.re < 0} ∩ Metric.ball 0 r
  have hs : IsOpen s := (isOpen_lt continuous_re continuous_const).inter Metric.isOpen_ball
  have hzs : z ∈ s := ⟨by simp [z, ht], by simpa [mem_ball_zero_iff, hzn] using htr⟩
  have dzs : DifferentiableOn ℂ (dslope gL z) s := by
    refine (differentiableOn_dslope (hs.mem_nhds hzs)).2 fun τ hτ => ?_
    refine (dL τ (fun h => ?_) (mem_ball_zero_iff.1 hτ.2).le hτ.1.le).differentiableWithinAt
    have := hτ.1; rw [h] at this; simp at this
  have hdz : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ (dslope gL z) τ := by
    intro τ h0 h1 h2
    rcases eq_or_ne τ z with rfl | h
    · exact (dzs _ hzs).differentiableAt (hs.mem_nhds hzs)
    · exact (differentiableAt_dslope_of_ne h).2 (dL τ h0 h1 h2)
  obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖dslope gL z τ‖ ≤ M := by
    have cz := ((dzs _ hzs).differentiableAt (hs.mem_nhds hzs)).continuousAt.norm
    obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.1
      (cz.eventually (gt_mem_nhds (lt_add_one ‖dslope gL z z‖)))
    refine ⟨max (‖dslope gL z z‖ + 1) (2 * C / δ), fun τ h0 h1 h2 => ?_⟩
    rcases lt_or_ge (dist τ z) δ with h3 | h3
    · exact (h h3).le.trans (le_max_left _ _)
    · have hne : τ ≠ z := by rintro rfl; rw [dist_self] at h3; linarith
      refine le_trans ?_ (le_max_right _ _)
      rw [dslope_of_ne _ hne, slope_def_field, norm_div]
      have b1 := hC τ h0 h1 h2
      have b2 := hC z hz0 (hzn.le.trans htr.le) (by simp [z, ht.le])
      refine div_le_div₀ (by linarith [norm_nonneg (gL τ)]) ((norm_sub_le _ _).trans (by linarith)) hδ ?_
      rwa [← dist_eq_norm]
  have hL : sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (dslope gL z) = 0 := by
    rw [sectorBdry, sub_eq_zero]
    exact sector_cauchy (C := M) hr (by linarith)
      (fun ρ hρ θ hθ => hdz _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2) (reL ρ hρ θ hθ))
      (fun ρ hρ θ hθ => hM _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2) (reL ρ hρ θ hθ))
  -- the boundary of the half disc avoids `z`
  have e1 : exp (((Real.pi / 2 : ℝ) : ℂ) * I) = I := by push_cast; exact exp_pi_div_two_mul_I
  have e2 : exp (((3 * Real.pi / 2 : ℝ) : ℂ) * I) = -I := by
    rw [show ((3 * Real.pi / 2 : ℝ) : ℂ) * I = Real.pi * I + ((Real.pi / 2 : ℝ) : ℂ) * I by push_cast; ring,
      exp_add, e1, exp_pi_mul_I]; ring
  have axis : ∀ u : ℂ, u.re = 0 → ∀ ρ : ℝ, (ρ : ℂ) * u ≠ z := by
    intro u hu ρ h
    have := congrArg re h
    simp [z, hu] at this; linarith
  have arc : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) ≠ z := fun θ h => by
    have := congrArg norm h; rw [pn r ⟨hr, le_rfl⟩, hzn] at this; linarith
  have split : sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (dslope gL z) =
      sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => gL τ / (τ + t)) -
        gL z * sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => 1 / (τ + t)) := by
    have ds : ∀ τ : ℂ, τ ≠ z → dslope gL z τ = gL τ / (τ + t) - gL z * (1 / (τ + t)) := fun τ h => by
      rw [dslope_of_ne _ h, slope_def_field, sub]; ring
    have ray : ∀ θ ∈ Icc (Real.pi / 2) (3 * Real.pi / 2), (exp (θ * I)).re = 0 →
        ∫ ρ in (0 : ℝ)..r, dslope gL z (ρ * exp (θ * I)) * exp (θ * I) =
        (∫ ρ in (0 : ℝ)..r, gL (ρ * exp (θ * I)) / (ρ * exp (θ * I) + t) * exp (θ * I)) -
          gL z * ∫ ρ in (0 : ℝ)..r, 1 / (ρ * exp (θ * I) + t) * exp (θ * I) := by
      intro θ hθ hu
      have n1 : ∀ ρ : ℝ, (ρ : ℂ) * exp (θ * I) + t ≠ 0 := fun ρ => by
        rw [sub]; exact sub_ne_zero.2 (axis _ hu ρ)
      have c1 : Continuous fun ρ : ℝ => 1 / ((ρ : ℂ) * exp (θ * I) + t) * exp (θ * I) :=
        (Continuous.div (by fun_prop) (by fun_prop) n1).mul continuous_const
      have i1 : IntervalIntegrable (fun ρ : ℝ => gL (ρ * exp (θ * I)) / (ρ * exp (θ * I) + t) *
          exp (θ * I)) volume 0 r := by
        rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hr.le]
        have co : ContinuousOn (fun ρ : ℝ => gL (ρ * exp (θ * I))) (Ioc 0 r) := fun ρ hρ =>
          ((dL _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2) (reL ρ hρ θ hθ)).continuousAt.comp
            (f := fun ρ : ℝ => (ρ : ℂ) * exp (θ * I)) (by fun_prop)).continuousWithinAt
        have b := c1.intervalIntegrable (μ := volume) 0 r
        rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hr.le] at b
        refine (b.norm.const_mul C).mono' ((co.div (by fun_prop) fun ρ _ => n1 ρ).mul
          continuousOn_const |>.aestronglyMeasurable measurableSet_Ioc)
          ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun ρ hρ => ?_))
        rw [show gL (ρ * exp (θ * I)) / (ρ * exp (θ * I) + t) * exp (θ * I) =
          gL (ρ * exp (θ * I)) * (1 / (ρ * exp (θ * I) + t) * exp (θ * I)) by ring, norm_mul]
        exact mul_le_mul_of_nonneg_right
          (hC _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2) (reL ρ hρ θ hθ)) (norm_nonneg _)
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub i1
        ((continuous_const.mul c1).intervalIntegrable _ _)]
      refine intervalIntegral.integral_congr fun ρ _ => ?_
      rw [ds _ (axis _ hu ρ)]; ring
    have carc : ∫ θ in (Real.pi / 2)..(3 * Real.pi / 2),
        dslope gL z (r * exp (θ * I)) * (r * exp (θ * I) * I) =
        (∫ θ in (Real.pi / 2)..(3 * Real.pi / 2),
          gL (r * exp (θ * I)) / (r * exp (θ * I) + t) * (r * exp (θ * I) * I)) -
          gL z * ∫ θ in (Real.pi / 2)..(3 * Real.pi / 2),
            1 / (r * exp (θ * I) + t) * (r * exp (θ * I) * I) := by
      have n1 : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) + t ≠ 0 := fun θ => by
        rw [sub]; exact sub_ne_zero.2 (arc θ)
      have c1 : Continuous fun θ : ℝ => 1 / ((r : ℂ) * exp (θ * I) + t) * (r * exp (θ * I) * I) :=
        (Continuous.div (by fun_prop) (by fun_prop) n1).mul (by fun_prop)
      have le : Real.pi / 2 ≤ 3 * Real.pi / 2 := by linarith
      have hrr : r ∈ Ioc 0 r := ⟨hr, le_rfl⟩
      have c2 : ContinuousOn (fun θ : ℝ => gL (r * exp (θ * I)) / (r * exp (θ * I) + t) *
          (r * exp (θ * I) * I)) (uIcc (Real.pi / 2) (3 * Real.pi / 2)) := by
        rw [uIcc_of_le le]
        intro θ hθ
        have h1 := (dL _ (p0 r hrr θ) (pn r hrr θ).le (reL r hrr θ hθ)).continuousAt.comp
          (f := fun θ : ℝ => (r : ℂ) * exp (θ * I)) (x := θ) (by fun_prop)
        exact ((h1.div (by fun_prop) (n1 θ)).mul (by fun_prop)).continuousWithinAt
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub
        c2.intervalIntegrable ((continuous_const.mul c1).intervalIntegrable _ _)]
      refine intervalIntegral.integral_congr fun θ _ => ?_
      rw [ds _ (arc θ)]; ring
    simp only [sectorBdry]
    rw [ray _ (left_mem_Icc.2 (by linarith)) (by rw [e1]; simp),
      ray _ (right_mem_Icc.2 (by linarith)) (by rw [e2]; simp), carc]
    ring
  rw [hL] at split
  linear_combination -split

end Complex.CauchyHeine
