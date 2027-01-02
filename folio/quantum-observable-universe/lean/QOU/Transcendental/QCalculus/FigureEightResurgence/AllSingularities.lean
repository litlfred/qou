import QOU.Transcendental.QCalculus.FigureEightResurgence.StateSectors
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateLimit
import QOU.Transcendental.QCalculus.FigureEightResurgence.SecJump
import QOU.Transcendental.QCalculus.FigureEightResurgence.SecStokes
import QOU.Transcendental.QCalculus.FigureEightResurgence.StokesRatio
import QOU.Transcendental.MathlibExt.CauchyHeine.FurtherSingularities
import QOU.Transcendental.MathlibExt.CauchyHeine.JumpOfSeries
import QOU.Transcendental.MathlibExt.CauchyHeine.CoeffUnique
import QOU.Transcendental.QCalculus.FigureEightResurgence.SecLEq

/-!
# All Borel singularities of the figure-eight knot in the upper half plane

One step of the chain in `FigureEightResurgence.lean`.

The Stokes relation on the imaginary axis (`sec_stokes`) is a convergent series in `e^{−2π/t}` (`stokes_ratio`). The
general theorem `Complex.CauchyHeine.exists_further_singularities` turns it into singularities.

Archimedean step: T3 figureEight_borel_singularities
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The Borel transform of the figure-eight knot, with all singularities in the upper half plane and their Stokes
constants.** Here `volR = V/(2π)`, so `2 * volR = V/π`. The Borel transform `B` is a sum of translates of one function
`Φ` on the slit plane, which near `0` is `c₀/δ + B(δ) log δ`. The factors are `3` and the coefficients of the integer
power series `diagJump` and `offJump`, that is `−8, −73, −638, …` and `9, 75, 642, …`. -/
theorem figureEight_borel_singularities {G : ℂ → ℂ → ℂ} (hG : IsState G) : ∃ (c : ℕ → ℂ) (B Φ : ℂ → ℂ),
    c 0 = (((3 : ℝ) ^ (-(1 / 4) : ℝ) : ℝ) : ℂ) ∧
    (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc (0 : ℝ) (1 / 8),
      ‖J0 G (√t : ℝ) * exp (volR / t) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
    DifferentiableOn ℂ B (Metric.ball 0 (2 * volR)) ∧
    (∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR), HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
    (∀ n, (starRingEnd ℂ) (c n) = c n) ∧
    (∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR), B ((starRingEnd ℂ) ζ) = (starRingEnd ℂ) (B ζ)) ∧
    DifferentiableOn ℂ Φ slitPlane ∧
    (∀ s : ℝ, 0 < s → s < 2 * volR → ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s) ∧
      ∀ δ ∈ Metric.ball (0 : ℂ) s, δ ∈ slitPlane → Φ δ = c 0 / δ + B δ * log δ + h δ) ∧
    ∀ N : ℕ, ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | -3 < ζ.im ∧ ζ.im < (N + 1) * (2 * Real.pi)} ∧
      ∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR), B ζ = H ζ + 1 / (2 * Real.pi) * (3 * Φ ((2 * volR : ℝ) - ζ) +
        ∑ n ∈ Finset.range N,
          (I * ((PowerSeries.coeff (n + 1) (QCalculus.FigureEightStokesQSeries.diagJump ℤ) : ℤ) : ℂ) *
              Φ (ζ - ((n + 1) * (2 * Real.pi) : ℝ) * I) +
            ((PowerSeries.coeff (n + 1) (QCalculus.FigureEightStokesQSeries.offJump ℤ) : ℤ) : ℂ) *
              Φ ((2 * volR : ℝ) + ((n + 1) * (2 * Real.pi) : ℝ) * I - ζ))) := by
  obtain ⟨v0, v1⟩ := volR_bounds
  have pi3 := Real.pi_gt_three
  obtain ⟨ρ, ρ0, -, s1, s2, hs⟩ := stokes_ratio
  have shift : ∀ f : PowerSeries ℂ, (Summable fun n => ‖PowerSeries.coeff n f‖ * ρ ^ n) →
      Summable fun n => ‖PowerSeries.coeff (n + 1) f‖ * ρ ^ n := fun f hf => by
    refine (((summable_nat_add_iff 1).2 hf).mul_right ρ⁻¹).congr fun n => ?_
    rw [pow_succ]; field_simp
  have jump := Complex.CauchyHeine.jump_of_series (state_sectors hG) (ω := 2 * Real.pi) (by positivity) ρ0
    (p := fun n => PowerSeries.coeff (n + 1) (toC (QCalculus.FigureEightStokesQSeries.diagJump ℤ)))
    (s := fun n => I * PowerSeries.coeff (n + 1) (toC (QCalculus.FigureEightStokesQSeries.offJump ℤ)))
    (shift _ s1) (by simpa only [norm_mul, norm_I, one_mul] using shift _ s2) fun t ht hx => by
      have t0 := ht.1
      have hκ : ‖(Real.exp (-(2 * Real.pi / t)) : ℂ)‖ ≤ ρ := by
        rw [norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]; exact hx
      obtain ⟨v, w, hv, hw, e1, e2⟩ := hs _ (by exact_mod_cast (Real.exp_pos _).ne') hκ
      have z1 : PowerSeries.coeff 0 (toC (QCalculus.FigureEightStokesQSeries.diagJump ℤ)) = 0 := by
        rw [toC, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply,
          QCalculus.FigureEightStokesQSeries.constantCoeff_diagJump, map_zero]
      have z2 : PowerSeries.coeff 0 (toC (QCalculus.FigureEightStokesQSeries.offJump ℤ)) = 0 := by
        rw [toC, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply,
          QCalculus.FigureEightStokesQSeries.constantCoeff_offJump, map_zero]
      have hv' := (hasSum_nat_add_iff' 1).2 hv
      have hw' := ((hasSum_nat_add_iff' 1).2 hw).mul_left I
      rw [Finset.sum_range_one, z1, zero_mul, sub_zero] at hv'
      rw [Finset.sum_range_one, z2, zero_mul, sub_zero] at hw'
      refine ⟨v, I * w, hv', hw'.congr_fun fun n => by ring, ?_⟩
      have st := sec_stokes hG t0
      rw [← e2] at st
      linear_combination (1 - v) * st + (secU G (t * I) +
        w * (I * (exp (I * (2 * volR : ℝ) * (t : ℂ)⁻¹) * secL G (t * -I)))) * e1
  obtain ⟨c, B, Φ, asy, dB, sB, dΦ, loc, dec⟩ :=
    Complex.CauchyHeine.exists_further_singularities (state_sectors hG)
      (κ := 3 * I) (by linarith) (by positivity : 0 < 2 * Real.pi)
      (fun t ht => (sec_jump hG ht.1 (by linarith [ht.2])).1) jump
  have real : ∀ n, (starRingEnd ℂ) (c n) = c n := congrFun
    (Complex.CauchyHeine.coeff_unique (f := fun t => secL G (-(t : ℂ))) (by norm_num : (0 : ℝ) < 1 / 4 / 2)
      (fun N => by
        obtain ⟨C, hC⟩ := asy N
        refine ⟨C, fun t ht => ?_⟩
        have e := (secL_eq hG (σ := (t : ℂ)) (by exact_mod_cast ht.1.ne') (by simpa using ht.1.le)).2
        rw [conj_ofReal] at e
        have h := hC t ht
        rw [← norm_conj, map_sub, ← e, map_sum] at h
        simpa only [map_mul, map_pow, map_neg, conj_ofReal] using h) asy)
  refine ⟨c, B, Φ, ?_, fun N => ?_, dB, sB, real, fun ζ hζ => ?_, dΦ, loc, fun N => ?_⟩
  · obtain ⟨C, hC⟩ := asy 1
    have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, t ∈ Ioc (0 : ℝ) (1 / 4 / 2) := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (by norm_num : (0 : ℝ) < 1 / 4 / 2))]
        with t h1 h2 using ⟨h1, h2⟩
    have lim : Tendsto (fun t : ℝ => secL G (-(t : ℂ))) (𝓝[>] 0) (𝓝 (c 0)) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      have t0 : Tendsto (fun t : ℝ => C * t ^ 1) (𝓝[>] 0) (𝓝 0) := by
        have : Continuous fun t : ℝ => C * t ^ 1 := by fun_prop
        simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
      refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
      filter_upwards [ev] with t ht
      simpa using hC t ht
    exact tendsto_nhds_unique lim (state_limit hG)
  · obtain ⟨C, hC⟩ := asy N
    refine ⟨C, fun t ht => ?_⟩
    rw [← (sec_jump hG ht.1 (by linarith [ht.2])).2.1]
    exact hC t ⟨ht.1, ht.2.trans (by norm_num)⟩
  · have h := (Complex.hasSum_conj'.2 (sB ζ hζ))
    refine (sB _ (by simpa using hζ)).unique (h.congr_fun fun n => ?_)
    simp only [map_mul, map_div₀, map_pow, real, map_natCast]
  · obtain ⟨H, dH, h⟩ := dec N
    refine ⟨H, dH, fun ζ hζ => ?_⟩
    have im : ζ.im < 2 * Real.pi := by
      have := (abs_im_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ)
      linarith [le_abs_self ζ.im]
    have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have q : (2 * Real.pi * I : ℂ)⁻¹ = -(I * (1 / (2 * Real.pi))) := by
      rw [mul_inv, inv_I]; ring
    rw [h ζ hζ im, q]
    simp only [toC, PowerSeries.coeff_map, eq_intCast]
    rw [mul_sub, Finset.mul_sum, mul_add (1 / (2 * Real.pi) : ℂ), Finset.mul_sum, sub_eq_add_neg, ← Finset.sum_neg_distrib]
    congr 2
    · linear_combination (-(1 / (2 * Real.pi)) * 3 * Φ ((2 * volR : ℝ) - ζ) : ℂ) * I_sq
    · refine Finset.sum_congr rfl fun n _ => ?_
      linear_combination (-(1 / (2 * Real.pi)) * ((PowerSeries.coeff (n + 1)
        (QCalculus.FigureEightStokesQSeries.offJump ℤ) : ℤ) : ℂ) *
          Φ ((2 * volR : ℝ) + ((n + 1) * (2 * Real.pi) : ℝ) * I - ζ)) * I_sq

end QOU.QCalculus.FigureEightResurgence
