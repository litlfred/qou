import QOU.Transcendental.CyclotomicLValueAnalytic.SummableCharDivPow
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ConvergesToTsumOfAbsLeInvSq

/-!
# Cyclotomic L-value decomposition, analytic step: `convergesTo_re_im_of_bounded`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

omit [Fact K.Prime] in
/-- **The series are located cuts** (Coev route (a), owner ruling 2026-11-30). For a bounded
coefficient `f` and `n ≥ 2`, the real and imaginary parts of `Σ_m f(m)/m^n` are the limits of
their partial sums at the explicit rate `2/(N+1)`; the `m = 0` term is `0` and is skipped. -/
theorem convergesTo_re_im_of_bounded (f : ℕ → ℂ) (hf : ∀ m, ‖f m‖ ≤ 1) {n : ℕ} (hn : 2 ≤ n) :
    QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, (f (k + 1) / ((k + 1 : ℕ) : ℂ) ^ n).re)
        (∑' m : ℕ, f m / (m : ℂ) ^ n).re ∧
      QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, (f (k + 1) / ((k + 1 : ℕ) : ℂ) ^ n).im)
        (∑' m : ℕ, f m / (m : ℂ) ^ n).im := by
  have hs := summable_char_div_pow f hf hn
  have hn0 : n ≠ 0 := by omega
  have h0 : f 0 / ((0 : ℕ) : ℂ) ^ n = 0 := by simp [hn0]
  have hshift : ∑' m : ℕ, f m / (m : ℂ) ^ n = ∑' k : ℕ, f (k + 1) / ((k + 1 : ℕ) : ℂ) ^ n := by
    rw [hs.tsum_eq_zero_add, h0, zero_add]
  have hs' : Summable fun k : ℕ => f (k + 1) / ((k + 1 : ℕ) : ℂ) ^ n :=
    (summable_nat_add_iff 1).mpr hs
  have hb : ∀ k : ℕ, ‖f (k + 1) / ((k + 1 : ℕ) : ℂ) ^ n‖ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
    intro k
    rw [norm_div, norm_pow, Complex.norm_natCast]
    have hk : (1 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_le_succ (Nat.zero_le k)
    calc ‖f (k + 1)‖ / ((k + 1 : ℕ) : ℝ) ^ n ≤ 1 / ((k + 1 : ℕ) : ℝ) ^ n :=
          div_le_div_of_nonneg_right (hf _) (by positivity)
      _ ≤ 1 / ((k + 1 : ℕ) : ℝ) ^ 2 :=
          one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hk hn)
      _ = 1 / ((k : ℝ) + 1) ^ 2 := by push_cast; ring
  rw [hshift, Complex.re_tsum hs', Complex.im_tsum hs']
  refine ⟨QOU.Transcendental.InvSquareSeriesLocatedCut.convergesTo_tsum_of_abs_le_inv_sq
      (fun k => (Complex.abs_re_le_norm _).trans (hb k)),
    QOU.Transcendental.InvSquareSeriesLocatedCut.convergesTo_tsum_of_abs_le_inv_sq
      (fun k => (Complex.abs_im_le_norm _).trans (hb k))⟩

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
