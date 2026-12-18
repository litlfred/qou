import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr

/-!
# The terms of the polylogarithm series, and geometric sums over roots of unity

The algebraic part of `QOU.Transcendental.MathlibExt.Polylog.Basic`, moved here unchanged
(same names, namespace `Polylog`): the terms `z^(n+1)/(n+1)^s` of the series (complex and
real), the coefficients `cₙ`, the elementary order estimates on the real terms, and the
geometric sum of a primitive `N`-th root of unity's powers. The sums `Li_s` themselves, their
convergence and analyticity stay in the analytic module.
-/

namespace Polylog

open Complex

/-- The `n`-th term `z^(n+1) / (n+1)^s` of the polylogarithm series. -/
noncomputable def term (s : ℕ) (z : ℂ) (n : ℕ) : ℂ :=
  z ^ (n + 1) / ((n + 1 : ℕ) : ℂ) ^ s

/-- The `n`-th term `x^(n+1) / (n+1)^s` of the real polylogarithm series. -/
noncomputable def realTerm (s : ℕ) (x : ℝ) (n : ℕ) : ℝ :=
  x ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ s

/-- The coefficients of `Li_s` in standard indexing: `c₀ = 0`, `cₙ = 1/nˢ`. -/
noncomputable def coeff (s : ℕ) (n : ℕ) : ℂ := if n = 0 then 0 else 1 / (n : ℂ) ^ s

/-- `1 ≤ (n+1)^s` for all naturals `n, s`. -/
theorem one_le_succ_pow (s n : ℕ) : (1 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) ^ s :=
  one_le_pow₀ (by exact_mod_cast Nat.succ_pos n)

/-- The absolute value of a real term is the real term at `|x|`. -/
theorem abs_realTerm (s : ℕ) (x : ℝ) (n : ℕ) : |realTerm s x n| = realTerm s |x| n := by
  rw [realTerm, realTerm, abs_div, abs_pow,
    abs_of_pos (show (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ s by positivity)]

/-- For `x ≥ 0`, the real term is nonnegative. -/
theorem realTerm_nonneg {x : ℝ} (hx : 0 ≤ x) (s n : ℕ) : 0 ≤ realTerm s x n := by
  unfold realTerm; positivity

/-- For `x ≥ 0`, the real term is at most `x^(n+1)`. -/
theorem realTerm_le_pow {x : ℝ} (hx : 0 ≤ x) (s n : ℕ) : realTerm s x n ≤ x ^ (n + 1) :=
  div_le_self (pow_nonneg hx _) (one_le_succ_pow s n)

/-- For `0 ≤ x ≤ 1`, the real term is at most `1/(n+1)^s`. -/
theorem realTerm_le_inv {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (s n : ℕ) :
    realTerm s x n ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ s := by
  unfold realTerm
  gcongr
  exact pow_le_one₀ hx0 hx1

/-- The real term is monotone in `x ≥ 0`. -/
theorem realTerm_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) (s n : ℕ) :
    realTerm s x n ≤ realTerm s y n := by
  unfold realTerm
  gcongr

/-- Geometric sums of a primitive `N`-th root of unity:
`∑_{j<N} (ζ^m)^j = N` if `N ∣ m`, and `0` otherwise. -/
theorem sum_range_pow_pow_eq {N : ℕ} {ζ : ℂ} (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ j ∈ Finset.range N, (ζ ^ m) ^ j = if N ∣ m then (N : ℂ) else 0 := by
  split_ifs with h
  · have : ζ ^ m = 1 := (hζ.pow_eq_one_iff_dvd m).mpr h
    simp [this]
  · have hne : ζ ^ m ≠ 1 := fun h' => h ((hζ.pow_eq_one_iff_dvd m).mp h')
    rw [geom_sum_eq hne, ← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow, sub_self,
      zero_div]

/-- On the open disc, a real term is at most `1 * |x| ^ n`. -/
theorem realTerm_abs_le_pow {x : ℝ} (hx : |x| < 1) (s n : ℕ) :
    |realTerm s x n| ≤ 1 * |x| ^ n := by
  rw [abs_realTerm, one_mul]
  refine (realTerm_le_pow (abs_nonneg x) s n).trans ?_
  rw [pow_succ]
  exact mul_le_of_le_one_right (pow_nonneg (abs_nonneg x) n) hx.le

/-- On the closed disc, a real term of weight `s ≥ 2` is at most `1 / (n + 1) ^ 2`. -/
theorem realTerm_abs_le_inv_sq {x : ℝ} (hx : |x| ≤ 1) {s : ℕ} (hs : 2 ≤ s) (n : ℕ) :
    |realTerm s x n| ≤ 1 / ((n : ℝ) + 1) ^ 2 := by
  rw [abs_realTerm]
  refine (realTerm_le_inv (abs_nonneg x) hx s n).trans ?_
  have h1 : (1 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos n
  calc 1 / ((n + 1 : ℕ) : ℝ) ^ s ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ 2 :=
        one_div_pow_le_one_div_pow_of_le h1 hs
    _ = 1 / ((n : ℝ) + 1) ^ 2 := by push_cast; ring

/-- Every coefficient of `Li_s` has norm at most `1`. -/
theorem norm_coeff_le_one (s n : ℕ) : ‖coeff s n‖ ≤ 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [coeff]
  · have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    simp only [coeff, hn.ne', if_false, norm_div, norm_one, norm_pow, Complex.norm_natCast]
    exact div_le_one_of_le₀ (one_le_pow₀ h1) (by positivity)

/-- The formal power series `∑ cₙ zⁿ` of `Li_s` has formal radius at least `1`. -/
theorem radius_coeff_ge_one (s : ℕ) :
    1 ≤ (FormalMultilinearSeries.ofScalars ℂ (coeff s)).radius := by
  have h : ∀ n : ℕ,
      ‖FormalMultilinearSeries.ofScalars ℂ (coeff s) n‖ * ((1 : NNReal) : ℝ) ^ n ≤ 1 := by
    intro n
    rw [FormalMultilinearSeries.ofScalars_norm]
    simpa using norm_coeff_le_one s n
  simpa using FormalMultilinearSeries.le_radius_of_bound _ 1 h

end Polylog
