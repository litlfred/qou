import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# The ratio test with an explicit rate: real and imaginary parts are located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
If a complex sequence satisfies `‖f (k+1)‖ ≤ ρ‖f k‖` for `k ≥ K₀` with `0 ≤ ρ < 1`, then
`‖f (K₀ + j)‖ ≤ ‖f K₀‖ρ^j`. So for `n ≥ K₀` the error of the `n`-th partial sum is at most
`‖f K₀‖/(1−ρ) · ρ^{n−K₀}`, and the real and imaginary parts of the partial sums are located
cuts (`convergesTo_of_geometric`). The series is summable as well.

Archimedean step: T2 convergesTo_re_im_tsum_of_ratio

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ComplexRatioTestLocatedCut

open QOU.Core.CutLimit

/-- **Ratio test with rate**: the real and imaginary parts of the partial sums are located
cuts with geometric rate `ρ`, and the series is summable. -/
theorem convergesTo_re_im_tsum_of_ratio {f : ℕ → ℂ} {ρ : ℝ} {K₀ : ℕ}
    (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) (h : ∀ k, K₀ ≤ k → ‖f (k + 1)‖ ≤ ρ * ‖f k‖) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).re) (∑' k, f k).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).im) (∑' k, f k).im ∧ Summable f := by
  have hgeo : ∀ j, ‖f (K₀ + j)‖ ≤ ‖f K₀‖ * ρ ^ j := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      calc ‖f (K₀ + (j + 1))‖ = ‖f ((K₀ + j) + 1)‖ := by rw [Nat.add_assoc]
        _ ≤ ρ * ‖f (K₀ + j)‖ := h _ (Nat.le_add_right _ _)
        _ ≤ ρ * (‖f K₀‖ * ρ ^ j) := by gcongr
        _ = ‖f K₀‖ * ρ ^ (j + 1) := by ring
  have hgs : Summable (fun j : ℕ => ‖f K₀‖ * ρ ^ j) :=
    (summable_geometric_of_lt_one hρ0 hρ).mul_left _
  have hsn : Summable (fun k => ‖f k‖) := by
    refine (summable_nat_add_iff K₀).mp ?_
    refine Summable.of_nonneg_of_le (fun j => norm_nonneg _) (fun j => ?_) hgs
    rw [Nat.add_comm]; exact hgeo j
  have hsf : Summable f := hsn.of_norm
  set C : ℝ := ‖f K₀‖ / (1 - ρ) with hC
  have herr : ∀ n, K₀ ≤ n → ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖ ≤ C * ρ ^ (n - K₀) := by
    intro n hn
    rw [← hsf.sum_add_tsum_nat_add n,
      show (∑ k ∈ Finset.range n, f k) - ((∑ k ∈ Finset.range n, f k) + ∑' k, f (k + n))
        = -∑' k, f (k + n) by ring, norm_neg]
    have h1 : Summable (fun k => ‖f (k + n)‖) := hsn.comp_injective (add_left_injective n)
    have h2 : Summable (fun k : ℕ => ‖f K₀‖ * ρ ^ (n - K₀) * ρ ^ k) :=
      (summable_geometric_of_lt_one hρ0 hρ).mul_left _
    have h3 : ∀ k, ‖f (k + n)‖ ≤ ‖f K₀‖ * ρ ^ (n - K₀) * ρ ^ k := by
      intro k
      have := hgeo (n - K₀ + k)
      rw [show K₀ + (n - K₀ + k) = k + n by omega, pow_add] at this
      linarith [this]
    calc ‖∑' k, f (k + n)‖ ≤ ∑' k, ‖f (k + n)‖ := norm_tsum_le_tsum_norm h1
      _ ≤ ∑' k : ℕ, ‖f K₀‖ * ρ ^ (n - K₀) * ρ ^ k := h1.tsum_le_tsum h3 h2
      _ = C * ρ ^ (n - K₀) := by
          rw [tsum_mul_left, tsum_geometric_of_lt_one hρ0 hρ, hC]; ring
  refine ⟨?_, ?_, hsf⟩
  · refine convergesTo_of_geometric (K₀ := K₀) (C := C) hρ0 hρ fun n hn => ?_
    rw [← Complex.sub_re]; exact (Complex.abs_re_le_norm _).trans (herr n hn)
  · refine convergesTo_of_geometric (K₀ := K₀) (C := C) hρ0 hρ fun n hn => ?_
    rw [← Complex.sub_im]; exact (Complex.abs_im_le_norm _).trans (herr n hn)

end QOU.Transcendental.ComplexRatioTestLocatedCut
