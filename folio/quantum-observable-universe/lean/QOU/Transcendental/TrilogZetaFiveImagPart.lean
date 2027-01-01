import Mathlib.NumberTheory.ZetaValues

/-!
# The imaginary part of `Li₃` at the primitive fifth root of unity

`Im Li₃(e^{2πi/5}) = ∑_{n ≥ 1} sin(2πn/5)/n³ = 4π³/125`, a rational multiple of `π³`.

This is the Bernoulli-polynomial evaluation of the odd Clausen-type series
(Mathlib's `hasSum_one_div_nat_pow_mul_sin` at `k = 1`, `x = 1/5`), with
`B₃(1/5) = 6/125`. Consequence for the depth accounting: the imaginary part of the
trilogarithm at `ζ₅` is not an independent weight-3 period class; only the real part
`Cl₃(2π/5) = ∑ cos(2πn/5)/n³` can carry the depth-3 (Borel regulator) content.
-/

namespace QOU.Transcendental.TrilogZetaFiveImagPart

open Real

/-- `B₃(1/5) = 6/125`. -/
theorem bernoulli_three_eval_one_fifth :
    (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 3)).eval (1 / 5 : ℝ) = 6 / 125 := by
  simp [Polynomial.bernoulli, Finset.sum_range_succ,
    bernoulli_eq_bernoulli'_of_ne_one, bernoulli'_two, bernoulli'_three, Nat.choose]
  norm_num

/-- `∑_{n} sin(2πn/5)/n³ = 4π³/125`. -/
theorem hasSum_sin_div_cube_one_fifth :
    HasSum (fun n : ℕ => 1 / (n : ℝ) ^ 3 * Real.sin (2 * π * n * (1 / 5)))
      (4 * π ^ 3 / 125) := by
  have h := hasSum_one_div_nat_pow_mul_sin (k := 1) one_ne_zero
    (x := (1 / 5 : ℝ)) ⟨by norm_num, by norm_num⟩
  norm_num only at h
  rw [bernoulli_three_eval_one_fifth] at h
  convert h using 1
  norm_num [Nat.factorial]
  ring

theorem tsum_sin_div_cube_one_fifth :
    ∑' n : ℕ, 1 / (n : ℝ) ^ 3 * Real.sin (2 * π * n * (1 / 5)) = 4 * π ^ 3 / 125 :=
  hasSum_sin_div_cube_one_fifth.tsum_eq

end QOU.Transcendental.TrilogZetaFiveImagPart
