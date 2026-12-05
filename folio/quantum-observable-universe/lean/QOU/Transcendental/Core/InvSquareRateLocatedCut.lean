import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.CutLimit

/-!
# Inverse-square dominated series as located cuts: the bare rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler tool for `scripts/coev-routing-audit.py`, route (a).

The rate of `QOU.Transcendental.InvSquareSeriesLocatedCut`, without that module's
applications (Clausen, Whitehead volume, Catalan), so that a new series dominated by
`1/(k+1)²` is routed without importing them:

* `abs_partial_sub_tsum_le_inv_sq`: `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`, from
  `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)` telescoping;
* `convergesTo_tsum_of_abs_le_inv_sq`: the sequence cut of the partial sums is
  located and contains the sum (`QOU.Core.CutLimit.ConvergesTo`); modulus `N > 2/ε`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.InvSquareRateLocatedCut

open QOU.Core.CutLimit

/-- **An explicit rate `C/(n+1)` gives the located cut.** The modulus is `N > C/ε`. -/
theorem convergesTo_of_inv_rate {a : ℕ → ℝ} {L C : ℝ}
    (h : ∀ n : ℕ, |a n - L| ≤ C / ((n : ℝ) + 1)) : ConvergesTo a L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_gt (C / ε)
  refine ⟨N, fun n hn => lt_of_le_of_lt (h n) ?_⟩
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hNn : (N : ℝ) ≤ n := by exact_mod_cast hn
  rw [div_lt_iff₀ hn1]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

/-- `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`: the telescoping majorant. -/
theorem inv_sq_le_telescope (k : ℝ) (hk : 0 ≤ k) :
    1 / (k + 1) ^ 2 ≤ 2 / (k + 1) - 2 / (k + 2) := by
  have h1 : 0 < k + 1 := by linarith
  have h2 : 0 < k + 2 := by linarith
  rw [div_sub_div _ _ h1.ne' h2.ne', div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-- The telescoping majorant sums to `2/(n+1)` from index `n` on. -/
theorem hasSum_telescope_from (n : ℕ) :
    HasSum (fun i : ℕ => 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ))
      (2 / ((n : ℝ) + 1)) := by
  have hpos : ∀ i : ℕ, 0 ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    have : 2 / ((i + n : ℕ) + 2 : ℝ) ≤ 2 / ((i + n : ℕ) + 1 : ℝ) := by
      gcongr
      linarith
    linarith
  refine (hasSum_iff_tendsto_nat_of_nonneg hpos _).mpr ?_
  have htel : ∀ m : ℕ, (∑ i ∈ Finset.range m,
      (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)))
        = 2 / ((n : ℝ) + 1) - 2 / ((m + n : ℕ) + 1 : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      push_cast
      ring
  simp_rw [htel]
  have h0 : Filter.Tendsto (fun m : ℕ => 2 / ((m + n : ℕ) + 1 : ℝ)) Filter.atTop (nhds 0) := by
    have : Filter.Tendsto (fun m : ℕ => ((m + n : ℕ) : ℝ) + 1) Filter.atTop Filter.atTop := by
      refine Filter.tendsto_atTop_add_const_right _ _ ?_
      exact tendsto_natCast_atTop_atTop.comp (Filter.tendsto_add_atTop_nat n)
    exact this.const_div_atTop 2
  simpa using (tendsto_const_nhds (x := 2 / ((n : ℝ) + 1))).sub h0

section General

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)
include hf

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`. -/
theorem abs_partial_sub_tsum_le_inv_sq (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ 2 / ((n : ℝ) + 1) := by
  have hsum : Summable f := Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun k => by
      rw [Real.norm_eq_abs, Nat.add_zero]
      exact (hf k).trans (inv_sq_le_telescope _ (by positivity)))
    (hasSum_telescope_from 0).summable)
  have hsplit := hsum.sum_add_tsum_nat_add n
  have hb : ∀ i : ℕ, ‖f (i + n)‖
      ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    rw [Real.norm_eq_abs]
    exact (hf (i + n)).trans (inv_sq_le_telescope _ (by positivity))
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb (hasSum_telescope_from n).summable
  rw [← hsplit, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)) :=
        Summable.tsum_le_tsum hb hnorm (hasSum_telescope_from n).summable
    _ = 2 / ((n : ℝ) + 1) := (hasSum_telescope_from n).tsum_eq

/-- **An inverse-square series is a located cut.** The sequence cut of the partial sums is
located and contains the sum; modulus `N > 2/ε`. -/
theorem convergesTo_tsum_of_abs_le_inv_sq :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_inv_rate (abs_partial_sub_tsum_le_inv_sq hf)

end General

end QOU.Transcendental.InvSquareRateLocatedCut
