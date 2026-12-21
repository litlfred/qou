import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Algebra.Polynomial.BigOperators
import QOU.Transcendental.MathlibExt.BorelCaratheodory
import QOU.Transcendental.MathlibExt.BorelCaratheodory.NormLeOfReLe
import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization

/-!
# The zero-free step of Hadamard factorization

**Proved here, sorry-free.** A zero-free entire function of order `≤ ρ` (in the sense of
`HadamardFactorization.IsEntireOfOrderLE`, with `0 ≤ ρ`) is `exp` of a polynomial
of degree `≤ ρ` (`exists_polynomial_of_zeroFree`).

The proof has three sorry-free pieces, each stated separately:

* `exists_polynomial_of_norm_le` — **generalised Liouville**: an entire `h` with
  `‖h z‖ ≤ K (1 + ‖z‖)^ρ` is a polynomial of `natDegree ≤ ρ`. The Taylor coefficients at `0`
  are the Cauchy coefficients on every circle (`HasFPowerSeriesAt.eq_formalMultilinearSeries`),
  and the Cauchy estimate gives `‖aₙ‖ ≤ K 2^ρ R^{ρ-n} → 0` for `n > ρ`.
* `exists_entire_log` — a zero-free entire function has an entire logarithm: the wedge
  integral of `f'/f` from `0` is a global primitive (Morera on every ball `ball 0 (‖z‖+1)`),
  and `f · exp(-h)` has zero derivative.
* `exists_norm_le_of_norm_exp_le` — **growth transfer** by Borel–Carathéodory
  (`BorelCaratheodory.norm_le_of_re_le`, applied to `h - h 0` on `ball 0 (2r)`):
  `Re h ≤ log A + C‖z‖^ρ` implies `‖h z‖ ≤ K (1 + ‖z‖)^ρ`.

**Not proved here.** Nothing about functions with zeros: the canonical product, the
quotient `f / P`, its zero-freeness, and the order estimate on `f / P` (which is the
genuinely hard part of Hadamard: a lower bound on `|P|` off small discs) remain open in
`HadamardFactorization.hadamard_factorization`.

-- Ref: [leitner2026] standard: Conway, Functions of One Complex Variable I, XI §2–3; Titchmarsh, The Theory of Functions, §5.5, §8.24

Archimedean step: T3 `coeff_eq_zero_of_norm_le`. The remaining 4 statement(s) of this file are one per module in the `HadamardZeroFree/` chain; import `QOU.Transcendental.MathlibExt.HadamardZeroFree.ExistsPolynomialOfZeroFree` for all of them.

-/

open Complex Metric Set Filter Topology
open scoped NNReal ENNReal Real

namespace HadamardZeroFree

/-! ## Generalised Liouville -/

/-- The Taylor coefficients at `0` of an entire `h` with polynomial growth of order `ρ`
vanish above `ρ`. -/
theorem coeff_eq_zero_of_norm_le {h : ℂ → ℂ} (hh : Differentiable ℂ h) {ρ K : ℝ}
    (hρ : 0 ≤ ρ) (hb : ∀ z, ‖h z‖ ≤ K * (1 + ‖z‖) ^ ρ) {n : ℕ} (hn : ρ < n) :
    (cauchyPowerSeries h 0 ((1 : ℝ≥0) : ℝ)).coeff n = 0 := by
  set p := cauchyPowerSeries h 0 ((1 : ℝ≥0) : ℝ) with hp
  have hK : 0 ≤ K := by
    have := (norm_nonneg _).trans (hb 0)
    simpa using this
  have hser : ∀ R : ℝ≥0, 0 < R → cauchyPowerSeries h 0 R = p := fun R hR =>
    (hh.hasFPowerSeriesOnBall 0 hR).hasFPowerSeriesAt.eq_formalMultilinearSeries
      (hh.hasFPowerSeriesOnBall 0 one_pos).hasFPowerSeriesAt
  -- Cauchy estimate on the circle of radius `R ≥ 1`.
  have hest : ∀ R : ℝ, 1 ≤ R → ‖p.coeff n‖ ≤ K * 2 ^ ρ * R ^ (-((n : ℝ) - ρ)) := by
    intro R hR
    have hR0 : 0 < R := by linarith
    have hRR : ((R.toNNReal : ℝ≥0) : ℝ) = R := Real.coe_toNNReal R hR0.le
    have hpos : (0 : ℝ≥0) < R.toNNReal := by simpa using hR0
    have h1 : ‖p.coeff n‖ = ‖cauchyPowerSeries h 0 R n‖ := by
      rw [← FormalMultilinearSeries.norm_apply_eq_norm_coef, ← hser _ hpos, hRR]
    have hint : (∫ θ in (0 : ℝ)..2 * π, ‖h (circleMap 0 R θ)‖) ≤ 2 * π * (K * (1 + R) ^ ρ) := by
      have hi : IntervalIntegrable (fun θ => ‖h (circleMap 0 R θ)‖) MeasureTheory.volume 0 (2 * π) :=
        ((hh.continuous.comp (continuous_circleMap 0 R)).norm).intervalIntegrable _ _
      calc (∫ θ in (0 : ℝ)..2 * π, ‖h (circleMap 0 R θ)‖)
          ≤ ∫ _ in (0 : ℝ)..2 * π, K * (1 + R) ^ ρ :=
            intervalIntegral.integral_mono_on Real.two_pi_pos.le hi intervalIntegrable_const
              (fun θ _ => by
                have := hb (circleMap 0 R θ)
                rwa [norm_circleMap_zero, abs_of_pos hR0] at this)
        _ = 2 * π * (K * (1 + R) ^ ρ) := by simp; ring
    have h2 := norm_cauchyPowerSeries_le h 0 R n
    rw [abs_of_pos hR0] at h2
    have h3 : ((2 * π)⁻¹ * ∫ θ in (0 : ℝ)..2 * π, ‖h (circleMap 0 R θ)‖) ≤ K * (1 + R) ^ ρ := by
      rw [inv_mul_le_iff₀ (by positivity)]; exact hint
    have h4 : (1 + R) ^ ρ ≤ 2 ^ ρ * R ^ ρ := by
      rw [← Real.mul_rpow (by norm_num) hR0.le]
      exact Real.rpow_le_rpow (by linarith) (by linarith) hρ
    have h5 : R ^ ρ * R⁻¹ ^ n = R ^ (-((n : ℝ) - ρ)) := by
      rw [inv_pow, ← Real.rpow_natCast, ← Real.rpow_neg hR0.le, ← Real.rpow_add hR0]
      congr 1; ring
    have hRn : 0 ≤ R⁻¹ ^ n := by positivity
    rw [h1]
    calc ‖cauchyPowerSeries h 0 R n‖
        ≤ ((2 * π)⁻¹ * ∫ θ in (0 : ℝ)..2 * π, ‖h (circleMap 0 R θ)‖) * R⁻¹ ^ n := h2
      _ ≤ (K * (2 ^ ρ * R ^ ρ)) * R⁻¹ ^ n :=
          mul_le_mul_of_nonneg_right (h3.trans (mul_le_mul_of_nonneg_left h4 hK)) hRn
      _ = K * 2 ^ ρ * (R ^ ρ * R⁻¹ ^ n) := by ring
      _ = K * 2 ^ ρ * R ^ (-((n : ℝ) - ρ)) := by rw [h5]
  have hlim : Tendsto (fun R : ℝ => K * 2 ^ ρ * R ^ (-((n : ℝ) - ρ))) atTop (𝓝 0) := by
    have := (tendsto_rpow_neg_atTop (y := (n : ℝ) - ρ) (by linarith)).const_mul (K * 2 ^ ρ)
    simpa using this
  have hle : ‖p.coeff n‖ ≤ 0 :=
    ge_of_tendsto hlim (eventually_atTop.mpr ⟨1, fun R hR => hest R hR⟩)
  exact norm_le_zero_iff.mp hle


end HadamardZeroFree
