import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut

/-!
# The polylogarithm as a located cut, with an explicit rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Routes the two `tsum` quantities of `Polylog` (`polylog`,
`realPolylog`, `QOU/Transcendental/MathlibExt/Polylog/Basic.lean`) for
`scripts/coev-routing-audit.py`, route (a):

* on the open disc, every weight `s`: the partial sums converge with the geometric
  rate `rⁿ/(1 − r)`, `r = |x|` or `‖z‖` (`realPolylog_convergesTo_of_abs_lt`,
  `polylog_re_convergesTo_of_norm_lt`, `polylog_im_convergesTo_of_norm_lt`);
* on the closed disc, weight `s ≥ 2`: the rate `2/(n+1)` of the inverse-square
  majorant (`realPolylog_convergesTo_of_abs_le`, `polylog_re_convergesTo_of_norm_le`,
  `polylog_im_convergesTo_of_norm_le`).

The complex value is located through its real and imaginary parts, each a real cut.
No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.PolylogLocatedCut

open Polylog QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

/-- On the open disc, a term is at most `rⁿ`, `r = |x|`. -/
theorem realTerm_abs_le_pow {x : ℝ} (hx : |x| < 1) (s n : ℕ) :
    |realTerm s x n| ≤ 1 * |x| ^ n := by
  rw [abs_realTerm, one_mul]
  refine (realTerm_le_pow (abs_nonneg x) s n).trans ?_
  rw [pow_succ]
  exact mul_le_of_le_one_right (pow_nonneg (abs_nonneg x) n) hx.le

/-- On the closed disc, a term of weight `s ≥ 2` is at most `1/(n+1)²`. -/
theorem realTerm_abs_le_inv_sq {x : ℝ} (hx : |x| ≤ 1) {s : ℕ} (hs : 2 ≤ s) (n : ℕ) :
    |realTerm s x n| ≤ 1 / ((n : ℝ) + 1) ^ 2 := by
  rw [abs_realTerm]
  refine (realTerm_le_inv (abs_nonneg x) hx s n).trans ?_
  have h1 : (1 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos n
  calc 1 / ((n + 1 : ℕ) : ℝ) ^ s ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ 2 :=
        one_div_pow_le_one_div_pow_of_le h1 hs
    _ = 1 / ((n : ℝ) + 1) ^ 2 := by push_cast; ring

/-! ### The real polylogarithm -/

/-- **`realPolylog s x` is a located cut on `|x| < 1`, by the geometric rate `|x|ⁿ/(1 − |x|)`.** -/
theorem realPolylog_convergesTo_of_abs_lt {x : ℝ} (hx : |x| < 1) (s : ℕ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, realTerm s x k) (realPolylog s x) :=
  convergesTo_tsum_of_abs_le_geometric (abs_nonneg x) hx (realTerm_abs_le_pow hx s)

/-- **`realPolylog s x` is a located cut on `|x| ≤ 1` for `s ≥ 2`, by the rate `2/(n+1)`.** -/
theorem realPolylog_convergesTo_of_abs_le {x : ℝ} (hx : |x| ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, realTerm s x k) (realPolylog s x) :=
  convergesTo_tsum_of_abs_le_inv_sq (realTerm_abs_le_inv_sq hx hs)

/-! ### The complex polylogarithm, through its real and imaginary parts -/

theorem polylog_re_eq {s : ℕ} {z : ℂ} (h : Summable (term s z)) :
    (polylog s z).re = ∑' k, (term s z k).re := by
  rw [polylog_eq_tsum_term, Complex.re_tsum h]

theorem polylog_im_eq {s : ℕ} {z : ℂ} (h : Summable (term s z)) :
    (polylog s z).im = ∑' k, (term s z k).im := by
  rw [polylog_eq_tsum_term, Complex.im_tsum h]

theorem abs_term_re_le (s : ℕ) (z : ℂ) (k : ℕ) : |(term s z k).re| ≤ realTerm s ‖z‖ k :=
  (Complex.abs_re_le_norm _).trans (norm_term s z k).le

theorem abs_term_im_le (s : ℕ) (z : ℂ) (k : ℕ) : |(term s z k).im| ≤ realTerm s ‖z‖ k :=
  (Complex.abs_im_le_norm _).trans (norm_term s z k).le

theorem realTerm_norm_eq_abs (s : ℕ) (z : ℂ) (k : ℕ) :
    realTerm s ‖z‖ k = |realTerm s ‖z‖ k| :=
  (abs_of_nonneg (realTerm_nonneg (norm_nonneg z) s k)).symm

/-- **`Re Li_s(z)` is a located cut on `‖z‖ < 1`, by the geometric rate.** -/
theorem polylog_re_convergesTo_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, term s z k).re) (polylog s z).re := by
  have hr : |‖z‖| < 1 := by rwa [abs_norm]
  simp_rw [Complex.re_sum]
  rw [polylog_re_eq (summable_term_of_norm_lt hz s)]
  refine convergesTo_tsum_of_abs_le_geometric (C := 1) (norm_nonneg z) hz fun k => ?_
  refine (abs_term_re_le s z k).trans ?_
  have h := realTerm_abs_le_pow hr s k
  rw [abs_norm] at h
  rwa [realTerm_norm_eq_abs]

/-- **`Im Li_s(z)` is a located cut on `‖z‖ < 1`, by the geometric rate.** -/
theorem polylog_im_convergesTo_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, term s z k).im) (polylog s z).im := by
  have hr : |‖z‖| < 1 := by rwa [abs_norm]
  simp_rw [Complex.im_sum]
  rw [polylog_im_eq (summable_term_of_norm_lt hz s)]
  refine convergesTo_tsum_of_abs_le_geometric (C := 1) (norm_nonneg z) hz fun k => ?_
  refine (abs_term_im_le s z k).trans ?_
  have h := realTerm_abs_le_pow hr s k
  rw [abs_norm] at h
  rwa [realTerm_norm_eq_abs]

/-- **`Re Li_s(z)` is a located cut on `‖z‖ ≤ 1` for `s ≥ 2`, by the rate `2/(n+1)`.** -/
theorem polylog_re_convergesTo_of_norm_le {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, term s z k).re) (polylog s z).re := by
  have hr : |‖z‖| ≤ 1 := by rwa [abs_norm]
  simp_rw [Complex.re_sum]
  rw [polylog_re_eq (summable_term_of_norm_le hz hs)]
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  refine (abs_term_re_le s z k).trans ?_
  rw [realTerm_norm_eq_abs]
  exact realTerm_abs_le_inv_sq hr hs k

/-- **`Im Li_s(z)` is a located cut on `‖z‖ ≤ 1` for `s ≥ 2`, by the rate `2/(n+1)`.** -/
theorem polylog_im_convergesTo_of_norm_le {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, term s z k).im) (polylog s z).im := by
  have hr : |‖z‖| ≤ 1 := by rwa [abs_norm]
  simp_rw [Complex.im_sum]
  rw [polylog_im_eq (summable_term_of_norm_le hz hs)]
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  refine (abs_term_im_le s z k).trans ?_
  rw [realTerm_norm_eq_abs]
  exact realTerm_abs_le_inv_sq hr hs k

end QOU.Transcendental.PolylogLocatedCut
