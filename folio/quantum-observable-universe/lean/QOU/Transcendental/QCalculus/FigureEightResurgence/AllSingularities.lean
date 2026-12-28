import QOU.Transcendental.QCalculus.FigureEightResurgence.StateSectors
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateLimit
import QOU.Transcendental.QCalculus.FigureEightResurgence.SecJump
import QOU.Transcendental.QCalculus.FigureEightResurgence.SecStokes
import QOU.Transcendental.QCalculus.FigureEightResurgence.StokesRatio
import QOU.Transcendental.MathlibExt.CauchyHeine.FurtherSingularities
import QOU.Transcendental.MathlibExt.CauchyHeine.JumpOfSeries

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

/-- **The Borel singularities of the figure-eight knot in the closed upper half plane, with their Stokes
constants.** Here `volR = V/(2π)`, so `2 * volR = V/π`. The coefficients of the integer power series `diagJump` and
`offJump` are `−8, −73, −638, …` and `9, 75, 642, …`. -/
theorem figureEight_borel_singularities {G : ℂ → ℂ → ℂ} (hG : IsState G) : ∃ (c : ℕ → ℂ) (B E F : ℂ → ℂ),
    c 0 = (((3 : ℝ) ^ (-(1 / 4) : ℝ) : ℝ) : ℂ) ∧
    (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc (0 : ℝ) (1 / 8),
      ‖J0 G (√t : ℝ) * exp (volR / t) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
    DifferentiableOn ℂ B (Metric.ball 0 (2 * volR)) ∧
    (∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR), HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
    (∀ s : ℝ, 0 < s → s < 2 * volR →
      ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball ((2 * volR : ℝ) : ℂ) s) ∧
        ∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR) ∩ Metric.ball ((2 * volR : ℝ) : ℂ) s,
          B ζ = 3 / (2 * Real.pi) *
            (c 0 / ((2 * volR : ℝ) - ζ) + B ((2 * volR : ℝ) - ζ) * log ((2 * volR : ℝ) - ζ)) + h ζ) ∧
    DifferentiableOn ℂ E {η | η.im < 0} ∧ DifferentiableOn ℂ F {η | η.im < 0} ∧
    (∀ s : ℝ, 0 < s → s < 2 * volR → ∃ k l : ℂ → ℂ, DifferentiableOn ℂ k (Metric.ball 0 s) ∧
      DifferentiableOn ℂ l (Metric.ball 0 s) ∧ ∀ η ∈ Metric.ball (0 : ℂ) s, η.im < 0 →
        E η = I / (2 * Real.pi) * (c 0 / η + B η * log η) + k η ∧
        F η = 1 / (2 * Real.pi) * (c 0 / -η + B (-η) * log (-η)) + l η) ∧
    ∀ N : ℕ, ∃ H : ℂ → ℂ,
      DifferentiableOn ℂ H {ζ | ζ.re < 2 * volR ∧ -3 < ζ.im ∧ ζ.im < (N + 1) * (2 * Real.pi)} ∧
      ∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR), B ζ = H ζ + ∑ n ∈ Finset.range N,
        (((PowerSeries.coeff (n + 1) (QCalculus.FigureEightStokesQSeries.diagJump ℤ) : ℤ) : ℂ) *
            E (ζ - ((n + 1) * (2 * Real.pi) : ℝ) * I) +
          ((PowerSeries.coeff (n + 1) (QCalculus.FigureEightStokesQSeries.offJump ℤ) : ℤ) : ℂ) *
            F (ζ - (2 * volR : ℝ) - ((n + 1) * (2 * Real.pi) : ℝ) * I)) := by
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
  obtain ⟨c, B, E, F, asy, dB, sB, sing, dE, dF, loc, dec⟩ :=
    Complex.CauchyHeine.exists_further_singularities (state_sectors hG)
      (κ := 3 * I) (by linarith) (by positivity : 0 < 2 * Real.pi)
      (fun t ht => (sec_jump hG ht.1 (by linarith [ht.2])).1) jump
  refine ⟨c, B, E, fun η => I * F η, ?_, fun N => ?_, dB, sB, fun s s0 s1 => ?_, dE, dF.const_mul _,
    fun s s0 s1 => ?_, fun N => ?_⟩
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
  · obtain ⟨h, dh, e⟩ := sing s s0 s1 (by linarith)
    refine ⟨h, dh, fun ζ hζ => ?_⟩
    rw [e ζ hζ]
    have : (3 * I / (2 * Real.pi * I) : ℂ) = 3 / (2 * Real.pi) := mul_div_mul_right _ _ I_ne_zero
    rw [this]
  · obtain ⟨k, l, dk, dl, h⟩ := loc s s0 s1
    refine ⟨k, fun η => I * l η, dk, dl.const_mul _, fun η h1 h2 => ⟨(h η h1 h2).1, ?_⟩⟩
    simp only
    rw [(h η h1 h2).2]
    linear_combination (-(1 / (2 * Real.pi)) * (c 0 / -η + B (-η) * log (-η)) : ℂ) * I_sq
  · obtain ⟨H, dH, h⟩ := dec N
    refine ⟨H, dH, fun ζ hζ => ?_⟩
    have im : ζ.im < 2 * Real.pi := by
      have := (abs_im_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ)
      linarith [le_abs_self ζ.im]
    rw [h ζ hζ im]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    simp only [toC, PowerSeries.coeff_map, eq_intCast]
    ring


end QOU.QCalculus.FigureEightResurgence
