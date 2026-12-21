import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.BraidKnotOctonion.JonquiereCyclotomicTateRationalityReal

/-!
# The polylogarithm series `Li_n z` (`n ≥ 2`, `‖z‖ ≤ 1`) as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `n ≥ 2` and `‖z‖ ≤ 1` each term `z^{m+1}/(m+1)^n` has norm at most `1/(m+1)²`,
so the real and imaginary parts of the partial sums are inverse-square series with
the rate `2/(n+1)`: both coordinates of `polylogSeries n z` are located cuts.

Archimedean step: T2 polylogSeries_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.PolylogSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut
open QOU.Transcendental.BraidKnotOctonion.JonquiereCyclotomicTateRationalityReal

/-- **`Li_n z` is a located cut in both coordinates for `n ≥ 2`, `‖z‖ ≤ 1`, by the rate
`2/(N+1)`.** -/
theorem polylogSeries_convergesTo {n : ℕ} (hn : 2 ≤ n) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ConvergesTo (fun N => (∑ m ∈ Finset.range N, z ^ (m + 1) / ((m : ℂ) + 1) ^ n).re)
        (polylogSeries n z).re ∧
      ConvergesTo (fun N => (∑ m ∈ Finset.range N, z ^ (m + 1) / ((m : ℂ) + 1) ^ n).im)
        (polylogSeries n z).im := by
  set f : ℕ → ℂ := fun m => z ^ (m + 1) / ((m : ℂ) + 1) ^ n
  have hf : ∀ m : ℕ, ‖f m‖ ≤ 1 / ((m : ℝ) + 1) ^ 2 := fun m => by
    have hm1 : (1 : ℝ) ≤ (m : ℝ) + 1 := by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
    have hcast : ‖((m : ℂ) + 1) ^ n‖ = ((m : ℝ) + 1) ^ n := by
      rw [norm_pow, show ((m : ℂ) + 1) = ((m + 1 : ℕ) : ℂ) by push_cast; ring,
        Complex.norm_natCast]
      push_cast; ring
    simp only [f]
    rw [norm_div, hcast, norm_pow]
    calc ‖z‖ ^ (m + 1) / ((m : ℝ) + 1) ^ n ≤ 1 / ((m : ℝ) + 1) ^ n := by
          gcongr; exact pow_le_one₀ (norm_nonneg z) hz
      _ ≤ 1 / ((m : ℝ) + 1) ^ 2 :=
          one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hm1 hn)
  have hmaj : Summable (fun m : ℕ => 1 / ((m : ℝ) + 1) ^ 2) :=
    summable_of_abs_le_inv_sq fun m => by rw [abs_of_nonneg (by positivity)]
  have hsum : Summable f := Summable.of_norm_bounded hmaj hf
  have hre := convergesTo_tsum_of_abs_le_inv_sq (f := fun m => (f m).re)
    (fun m => (Complex.abs_re_le_norm _).trans (hf m))
  have him := convergesTo_tsum_of_abs_le_inv_sq (f := fun m => (f m).im)
    (fun m => (Complex.abs_im_le_norm _).trans (hf m))
  rw [← Complex.re_tsum hsum] at hre
  rw [← Complex.im_tsum hsum] at him
  exact ⟨by simpa [f, polylogSeries, Complex.re_sum] using hre,
    by simpa [f, polylogSeries, Complex.im_sum] using him⟩

end QOU.Transcendental.PolylogSeriesLocatedCut
