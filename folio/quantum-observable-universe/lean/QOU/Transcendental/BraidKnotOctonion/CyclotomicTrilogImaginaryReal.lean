import Mathlib.NumberTheory.ZetaValues
import BraidKnotOctonion.CyclotomicTrilogImaginary

/-!
# Im Li_3(ζ_n) closed form at every root of unity (archimedean Fourier series)

Archimedean formalisation of `prop:cyclotomic-trilog-imaginary-closed-form`
consuming the polynomial evaluation `two_mul_bernoulli3_eval` from
`BraidKnotOctonion.CyclotomicTrilogImaginary`.

-- Ref: [lewin1981] Polylogarithms and Associated Functions, Ch. 7
-/

namespace QOU.BraidKnot.CyclotomicTrilogImaginary

open Polylogarithm

/-- **Theorem A, proved for every `n ≥ 1`.** With `Im Li₃(ζₙ) = Σ_{m ≥ 1} sin(2πm/n)/m³`,
`Im Li₃(ζₙ) = (n − 1)(n − 2) π³ / (3 n³)` via the Fourier series of `B₃` at `x = 1/n`
(`hasSum_one_div_nat_pow_mul_sin`, `k = 1`). -/
-- Ref: [lewin1981] Polylogarithms and Associated Functions, Ch. 7
theorem imLi3_zeta_hasSum (n : ℕ) (hn : 1 ≤ n) :
    HasSum (fun m : ℕ => 1 / (m : ℝ) ^ 3 * Real.sin (2 * Real.pi * m / n))
      (imLi3ZetaPredicted (n : ℝ) (Real.pi ^ 3)) := by
  have hx : (1 / (n : ℝ)) ∈ Set.Icc (0 : ℝ) 1 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    constructor
    · positivity
    · rw [div_le_one (by linarith)]; exact this
  have h := hasSum_one_div_nat_pow_mul_sin (k := 1) one_ne_zero hx
  rw [show Polynomial.eval (1 / (n : ℝ)) (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 3))
      = (1 / (n : ℝ)) ^ 3 - 3 / 2 * (1 / (n : ℝ)) ^ 2 + 1 / 2 * (1 / (n : ℝ)) by
    linarith [two_mul_bernoulli3_eval (1 / (n : ℝ))]] at h
  have hn0 : (n : ℝ) ≠ 0 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  convert h using 1
  · funext m
    congr 2
    field_simp
  · unfold imLi3ZetaPredicted
    field_simp
    norm_num [Nat.factorial]
    ring

end QOU.BraidKnot.CyclotomicTrilogImaginary
