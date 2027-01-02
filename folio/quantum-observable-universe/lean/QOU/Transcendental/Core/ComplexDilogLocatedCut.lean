import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm

/-!
# The complex dilogarithm `Li₂ z` on the closed disc as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
On `‖z‖ ≤ 1` each term `z^{k+1}/(k+1)²` has norm at most `1/(k+1)²`, so the
real and imaginary parts of the partial sums are inverse-square series with the
rate `2/(n+1)`: both coordinates of `Li₂ z` are located cuts.

Archimedean step: T2 cLiTwo_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ComplexDilogLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`Li₂ z` is a located cut in both coordinates on `‖z‖ ≤ 1`, by the rate
`2/(n+1)`.** -/
theorem cLiTwo_convergesTo {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, z ^ (k + 1) / ((k : ℂ) + 1) ^ 2).re)
        (QOU.MathlibExt.cLiTwo z).re ∧
      ConvergesTo (fun n => (∑ k ∈ Finset.range n, z ^ (k + 1) / ((k : ℂ) + 1) ^ 2).im)
        (QOU.MathlibExt.cLiTwo z).im := by
  set f : ℕ → ℂ := fun k => z ^ (k + 1) / ((k : ℂ) + 1) ^ 2
  have hf : ∀ k : ℕ, ‖f k‖ ≤ 1 / ((k : ℝ) + 1) ^ 2 := fun k => by
    have hcast : ‖((k : ℂ) + 1) ^ 2‖ = ((k : ℝ) + 1) ^ 2 := by
      rw [norm_pow, show ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) by push_cast; ring,
        Complex.norm_natCast]
      push_cast; ring
    simp only [f]
    rw [norm_div, hcast, norm_pow]
    gcongr
    exact pow_le_one₀ (norm_nonneg z) hz
  have hmaj : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) :=
    summable_of_abs_le_inv_sq fun k => by rw [abs_of_nonneg (by positivity)]
  have hsum : Summable f := Summable.of_norm_bounded hmaj hf
  have hre := convergesTo_tsum_of_abs_le_inv_sq (f := fun k => (f k).re)
    (fun k => (Complex.abs_re_le_norm _).trans (hf k))
  have him := convergesTo_tsum_of_abs_le_inv_sq (f := fun k => (f k).im)
    (fun k => (Complex.abs_im_le_norm _).trans (hf k))
  rw [← Complex.re_tsum hsum] at hre
  rw [← Complex.im_tsum hsum] at him
  exact ⟨by simpa [f, Complex.re_sum, MathlibExt.cLiTwo] using hre,
    by simpa [f, Complex.im_sum, MathlibExt.cLiTwo] using him⟩

end QOU.Transcendental.ComplexDilogLocatedCut
