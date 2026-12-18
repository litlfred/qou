import QOU.Transcendental.Core.RatioMajorantLocatedCut
import Mathlib.Analysis.Complex.Basic

/-!
# Complex series with a halving real majorant: real and imaginary parts are located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
If `‖f i‖ ≤ g i` for a complex sequence `f` and the real majorant halves from some
index on (`g (i+1) ≤ g i / 2` for `i ≥ K₀`), the error of the partial sums of `f` is
at most the error of the partial sums of `g`. That error has the halving rate of
`RatioMajorantLocatedCut.convergesTo_tsum_of_halving_majorant`, so the real and imaginary
parts of the partial sums of `f` are located cuts, and the complex error has the same
`ε`–`N` rate (so constant multiples of the sum are located too). This is the complex companion used by
the `q`-series of the Garoufalidis–Wheeler figure-eight sums.

Archimedean step: T2 convergesTo_re_im_tsum_of_halving_majorant

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ComplexRatioMajorantLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.RatioMajorantLocatedCut

/-- **A complex series with a halving real majorant is a pair of located cuts**, with the
complex error `ε`–`N` rate and summability as the last two conjuncts. -/
theorem convergesTo_re_im_tsum_of_halving_majorant {f : ℕ → ℂ} {g : ℕ → ℝ} {K₀ : ℕ}
    (hfg : ∀ i, ‖f i‖ ≤ g i) (hg : ∀ i, K₀ ≤ i → g (i + 1) ≤ g i / 2) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).re) (∑' k, f k).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).im) (∑' k, f k).im ∧
    (∀ ε > 0, ∃ N, ∀ n ≥ N, ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖ < ε) ∧ Summable f := by
  have hg0 : ∀ i, 0 ≤ g i := fun i => (norm_nonneg _).trans (hfg i)
  have hgeo : ∀ j, g (j + K₀) ≤ g K₀ * (1 / 2) ^ j := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      calc g (j + 1 + K₀) = g ((j + K₀) + 1) := by rw [Nat.add_right_comm]
        _ ≤ g (j + K₀) / 2 := hg _ (Nat.le_add_left _ _)
        _ ≤ g K₀ * (1 / 2) ^ j / 2 := by gcongr
        _ = g K₀ * (1 / 2) ^ (j + 1) := by ring
  have hsg : Summable g := by
    refine (summable_nat_add_iff K₀).mp ?_
    refine Summable.of_nonneg_of_le (fun j => hg0 _) hgeo ?_
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have hsfn : Summable (fun k => ‖f k‖) := Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hfg hsg
  have hsf : Summable f := hsfn.of_norm
  have hR := tendstoEps_of_convergesTo
    (convergesTo_tsum_of_halving_majorant (f := g) (K₀ := K₀)
      (fun i => (abs_of_nonneg (hg0 i)).le) hg)
  have herr : ∀ n, ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖ ≤
      |(∑ k ∈ Finset.range n, g k) - ∑' k, g k| := by
    intro n
    rw [← hsf.sum_add_tsum_nat_add n, ← hsg.sum_add_tsum_nat_add n]
    have htail : 0 ≤ ∑' k, g (k + n) := tsum_nonneg fun k => hg0 _
    rw [show (∑ k ∈ Finset.range n, f k) - ((∑ k ∈ Finset.range n, f k) + ∑' k, f (k + n))
        = -∑' k, f (k + n) by ring,
      show (∑ k ∈ Finset.range n, g k) - ((∑ k ∈ Finset.range n, g k) + ∑' k, g (k + n))
        = -∑' k, g (k + n) by ring,
      norm_neg, abs_neg, abs_of_nonneg htail]
    have h1 : Summable (fun k => ‖f (k + n)‖) := hsfn.comp_injective (add_left_injective n)
    have h2 : Summable (fun k => g (k + n)) := hsg.comp_injective (add_left_injective n)
    exact (norm_tsum_le_tsum_norm h1).trans (h1.tsum_le_tsum (fun k => hfg (k + n)) h2)
  have key : ∀ ε > 0, ∃ N, ∀ n ≥ N, ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖ < ε := by
    intro ε hε
    obtain ⟨N, hN⟩ := hR ε hε
    exact ⟨N, fun n hn => lt_of_le_of_lt (herr n) (hN n hn)⟩
  refine ⟨?_, ?_, key, hsf⟩
  · refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := key ε hε
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩
    rw [← Complex.sub_re]; exact Complex.abs_re_le_norm _
  · refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := key ε hε
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩
    rw [← Complex.sub_im]; exact Complex.abs_im_le_norm _

end QOU.Transcendental.ComplexRatioMajorantLocatedCut
