import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# Geometrically dominated series as located cuts, with an explicit rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler tool for `scripts/coev-routing-audit.py`, route (a).

A `tsum` is a limit whose existence is not witnessed. For a real series dominated
by `C·r^m` with `0 ≤ r < 1` the limit is replaced by its cut, with a rate:

* `abs_partial_sub_tsum_le_geometric`: `|∑_{k<n} f k − ∑' k, f k| ≤ C·rⁿ/(1 − r)`;
* `convergesTo_of_geometric_rate`: a sequence within `C·rⁿ` of `L` converges to `L`
  as a located cut (`QOU.Core.CutLimit.ConvergesTo`); the modulus is the first `N`
  with `(|C| + 1)·r^N < ε`;
* `convergesTo_tsum_of_abs_le_geometric`: the two together.

The same argument as `QOU.Transcendental.JacobiThetaLocatedCut` (there over `ℂ`, two-sided),
stated once for real one-sided series so that each transcendental quantity defined by such
a series is routed by one line. No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.GeometricSeriesLocatedCut

open QOU.Core.CutLimit

variable {f : ℕ → ℝ} {C r : ℝ}

/-- A series dominated by `C·r^m`, `0 ≤ r < 1`, is summable. -/
theorem summable_of_abs_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) : Summable f :=
  Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun m => by rw [Real.norm_eq_abs]; exact h m)
    ((summable_geometric_of_lt_one hr0 hr).mul_left C))

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ C·rⁿ/(1 − r)`. -/
theorem abs_partial_sub_tsum_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ C * r ^ n / (1 - r) := by
  have hsum := summable_of_abs_le_geometric hr0 hr h
  have hb : ∀ i : ℕ, ‖f (i + n)‖ ≤ C * r ^ n * r ^ i := by
    intro i
    rw [Real.norm_eq_abs]
    calc |f (i + n)| ≤ C * r ^ (i + n) := h _
      _ = C * r ^ n * r ^ i := by ring
  have hmaj : Summable (fun i : ℕ => C * r ^ n * r ^ i) :=
    (summable_geometric_of_lt_one hr0 hr).mul_left _
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb hmaj
  rw [← hsum.sum_add_tsum_nat_add n, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, C * r ^ n * r ^ i := Summable.tsum_le_tsum hb hnorm hmaj
    _ = C * r ^ n / (1 - r) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr, div_eq_mul_inv]

/-- **From a geometric rate to the located cut.** A sequence within `C·rⁿ` of `L`,
`0 ≤ r < 1`, converges to `L` as a located cut. -/
theorem convergesTo_of_geometric_rate {s : ℕ → ℝ} {L : ℝ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ n : ℕ, |s n - L| ≤ C * r ^ n) : ConvergesTo s L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : (0 : ℝ) < |C| + 1)) hr
  refine ⟨N, fun n hn => ?_⟩
  have hpow : r ^ n ≤ r ^ N := pow_le_pow_of_le_one hr0 hr.le hn
  have hC : C * r ^ n ≤ (|C| + 1) * r ^ N := by
    have h1 : C * r ^ n ≤ |C| * r ^ n :=
      mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg hr0 _)
    have h2 : |C| * r ^ n ≤ (|C| + 1) * r ^ N :=
      mul_le_mul (by linarith) hpow (pow_nonneg hr0 _) (by positivity)
    linarith
  have hlt : (|C| + 1) * r ^ N < ε := by
    rw [lt_div_iff₀ (by positivity)] at hN
    linarith [mul_comm (r ^ N) (|C| + 1)]
  exact lt_of_le_of_lt ((h n).trans hC) hlt

/-- **A geometrically dominated series is a located cut.** The sequence cut of the
partial sums is located and contains the sum, by the rate `C·rⁿ/(1 − r)`. -/
theorem convergesTo_tsum_of_abs_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_geometric_rate (C := C / (1 - r)) hr0 hr fun n =>
    (abs_partial_sub_tsum_le_geometric hr0 hr h n).trans (le_of_eq (by ring))

end QOU.Transcendental.GeometricSeriesLocatedCut
