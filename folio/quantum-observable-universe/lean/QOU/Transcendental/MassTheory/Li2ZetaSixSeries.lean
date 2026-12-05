import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `Li₂(ζ₆) = π²/36 + i·Vol(4₁)/2`, as a series

Closes a cited step of the complex-volume split (`Fig8MotivicPeriodMap.li2Zeta6Re/Im`). With
`Li₂(z) = Σ_{n≥1} zⁿ/n²` on the unit circle and `ζ₆ = e^{iπ/3}`:

* real part: `Σ cos(nπ/3)/n² = π²/36` (`hasSum_cos_pi_div_three`), from Mathlib's Bernoulli
  Fourier series `hasSum_one_div_nat_pow_mul_cos` at `x = 1/6`, `B₂(1/6) = 1/36`;
* imaginary part: `Σ sin(nπ/3)/n² = Cl₂(π/3) = Vol(4₁)/2` (`hasSum_sin_pi_div_three`), which
  is qou's definition `VOL_4_1 = 2·Cl₂(π/3)`;
* together (`hasSum_li2_zeta6`): `Σ ζ₆ⁿ/n² = π²/36 + i·Vol(4₁)/2`.

The real part is a rational multiple of `π²` (the area/Chern–Simons sector, `D₂ = 0`); the
imaginary part is the volume. Both are now proved, not cited.

Archimedean step: T2 hasSum_li2_zeta6
-/

namespace QOU.Archimedean.Fig8Motive

open Real Complex

theorem bernoulli_two_eval_one_sixth :
    (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 2)).eval (1 / 6 : ℝ) = 1 / 36 := by
  rw [Polynomial.eval_map, Polynomial.bernoulli, Polynomial.eval₂_finset_sum]
  simp [Finset.sum_range_succ, Polynomial.eval₂_monomial, bernoulli, bernoulli'_one,
    bernoulli'_two, bernoulli'_zero]
  norm_num

/-- **Real part.** `Σ_{n≥1} cos(nπ/3)/n² = π²/36`. -/
theorem hasSum_cos_pi_div_three :
    HasSum (fun n : ℕ => 1 / (n : ℝ) ^ 2 * Real.cos (n * (π / 3))) (π ^ 2 / 36) := by
  have h := hasSum_one_div_nat_pow_mul_cos (k := 1) one_ne_zero
    (x := 1 / 6) ⟨by norm_num, by norm_num⟩
  rw [bernoulli_two_eval_one_sixth] at h
  convert h using 1
  · ext n; congr 1; ring_nf
  · norm_num [Nat.factorial]; ring

theorem summable_sin_div_sq (θ : ℝ) :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2 * Real.sin (n * θ)) := by
  refine Summable.of_norm_bounded (g := fun n : ℕ => 1 / (n : ℝ) ^ 2)
    (Real.summable_one_div_nat_pow.mpr one_lt_two) (fun n => ?_)
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity)]
  exact mul_le_of_le_one_right (by positivity) (Real.abs_sin_le_one _)

/-- **Imaginary part.** `Σ_{n≥1} sin(nπ/3)/n² = Vol(4₁)/2`. -/
theorem hasSum_sin_pi_div_three :
    HasSum (fun n : ℕ => 1 / (n : ℝ) ^ 2 * Real.sin (n * (π / 3)))
      (QOU.Knot.FigureEightVolume.VOL_4_1 / 2) := by
  set g : ℕ → ℝ := fun n => 1 / (n : ℝ) ^ 2 * Real.sin (n * (π / 3)) with hg
  have hshift : (fun k : ℕ => g (k + 1))
      = fun k : ℕ => Real.sin ((k + 1) * (π / 3)) / ((k : ℝ) + 1) ^ 2 := by
    ext k; simp only [hg]; push_cast; ring
  have hsum : Summable (fun k : ℕ => g (k + 1)) :=
    (summable_nat_add_iff 1).mpr (summable_sin_div_sq (π / 3))
  have h1 : HasSum (fun k : ℕ => g (k + 1)) (ClausenFunctionMathlibFiller.Cl_2 (π / 3)) := by
    unfold ClausenFunctionMathlibFiller.Cl_2
    rw [← hshift]
    exact hsum.hasSum
  have hv : QOU.Knot.FigureEightVolume.VOL_4_1 / 2 = ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
    rw [QOU.Knot.FigureEightVolume.VOL_4_1]; ring
  rw [hv]
  have h0 : ∑ i ∈ Finset.range 1, g i = 0 := by simp [hg]
  have := (hasSum_nat_add_iff' 1).mp (by rw [h0, sub_zero]; exact h1)
  exact this

/-- **`Li₂(ζ₆) = π²/36 + i·Vol(4₁)/2`**, with `Li₂(z) = Σ zⁿ/n²` and `ζ₆ = e^{iπ/3}`. -/
theorem hasSum_li2_zeta6 :
    HasSum (fun n : ℕ => Complex.exp (Complex.I * (π / 3)) ^ n / (n : ℂ) ^ 2)
      ((π : ℂ) ^ 2 / 36 + Complex.I * (QOU.Knot.FigureEightVolume.VOL_4_1 / 2 : ℝ)) := by
  have hc := (Complex.hasSum_ofReal.mpr hasSum_cos_pi_div_three)
  have hs := (Complex.hasSum_ofReal.mpr hasSum_sin_pi_div_three).mul_left Complex.I
  convert hc.add hs using 1
  · ext n
    rw [← Complex.exp_nat_mul, show (n : ℂ) * (Complex.I * (π / 3)) = ((n * (π / 3) : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    push_cast; ring
  · push_cast; ring

end QOU.Archimedean.Fig8Motive
