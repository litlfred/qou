import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# Complex series with a geometric majorant: real and imaginary parts are located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
If `‖f k‖ ≤ C·b^k` with `0 ≤ b < 1`, the error of the `n`-th partial sum is at most
`C/(1−b)·b^n`. So the real and imaginary parts of the partial sums are located cuts
(`convergesTo_of_geometric`), and the series is summable.

Archimedean step: T2 convergesTo_re_im_tsum_of_geometric_majorant

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ComplexGeometricMajorantLocatedCut

open QOU.Core.CutLimit

/-- **A complex series with a geometric majorant is a pair of located cuts** with rate `b`,
and it is summable. -/
theorem convergesTo_re_im_tsum_of_geometric_majorant {f : ℕ → ℂ} {C b : ℝ}
    (hb0 : 0 ≤ b) (hb : b < 1) (h : ∀ k, ‖f k‖ ≤ C * b ^ k) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).re) (∑' k, f k).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).im) (∑' k, f k).im ∧ Summable f := by
  have hgs : Summable (fun k : ℕ => C * b ^ k) :=
    (summable_geometric_of_lt_one hb0 hb).mul_left _
  have hsn : Summable (fun k => ‖f k‖) :=
    Summable.of_nonneg_of_le (fun k => norm_nonneg _) h hgs
  have hsf : Summable f := hsn.of_norm
  set D : ℝ := C / (1 - b) with hD
  have herr : ∀ n, ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖ ≤ D * b ^ (n - 0) := by
    intro n
    rw [← hsf.sum_add_tsum_nat_add n,
      show (∑ k ∈ Finset.range n, f k) - ((∑ k ∈ Finset.range n, f k) + ∑' k, f (k + n))
        = -∑' k, f (k + n) by ring, norm_neg, Nat.sub_zero]
    have h1 : Summable (fun k => ‖f (k + n)‖) := hsn.comp_injective (add_left_injective n)
    have h2 : Summable (fun k : ℕ => C * b ^ n * b ^ k) :=
      (summable_geometric_of_lt_one hb0 hb).mul_left _
    have h3 : ∀ k, ‖f (k + n)‖ ≤ C * b ^ n * b ^ k := fun k => by
      have := h (k + n); rw [pow_add] at this; linarith [this]
    calc ‖∑' k, f (k + n)‖ ≤ ∑' k, ‖f (k + n)‖ := norm_tsum_le_tsum_norm h1
      _ ≤ ∑' k : ℕ, C * b ^ n * b ^ k := h1.tsum_le_tsum h3 h2
      _ = D * b ^ n := by rw [tsum_mul_left, tsum_geometric_of_lt_one hb0 hb, hD]; ring
  refine ⟨?_, ?_, hsf⟩
  · refine convergesTo_of_geometric (K₀ := 0) (C := D) hb0 hb fun n _ => ?_
    rw [← Complex.sub_re]; exact (Complex.abs_re_le_norm _).trans (herr n)
  · refine convergesTo_of_geometric (K₀ := 0) (C := D) hb0 hb fun n _ => ?_
    rw [← Complex.sub_im]; exact (Complex.abs_im_le_norm _).trans (herr n)

end QOU.Transcendental.ComplexGeometricMajorantLocatedCut
