import Mathlib.NumberTheory.Bernoulli
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The Bernoulli coefficients `ζ(−m)` and the terms of the Bernoulli tail

The algebraic part of `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet`, moved here unchanged
(same names, namespace `Polylog.BernoulliJet`): the rational `ζ(−m) = (−1)^m B_{m+1}/(m+1)`
from Mathlib's `bernoulli`, the vanishing of the even-index ones for `m ≥ 2`, the absolute
value formula, and the terms `ζ(−m)(−x)^{m+s}/(m+s)!` of the tail with their value at `x = 0`
and their odd-index form. The tail sum, its convergence and the jet identities stay in the
analytic module.
-/

set_option autoImplicit false

namespace Polylog
namespace BernoulliJet

/-- `ζ(−m)` as a rational number: `(−1)^m B_{m+1}/(m+1)`. -/
def zetaNeg (m : ℕ) : ℚ := (-1) ^ m * bernoulli (m + 1) / (m + 1)

/-- The `m`-th tail term `ζ(−m) (−x)^{m+s}/(m+s)!`. -/
noncomputable def tailTerm (s : ℕ) (x : ℝ) (m : ℕ) : ℝ :=
  (zetaNeg m : ℝ) * (-x) ^ (m + s) / ((m + s).factorial : ℝ)

/-- `|ζ(−m)| = |B_{m+1}|/(m+1)`. -/
theorem abs_zetaNeg (m : ℕ) :
    |((zetaNeg m : ℚ) : ℝ)| = |(bernoulli (m + 1) : ℝ)| / ((m : ℝ) + 1) := by
  unfold zetaNeg
  push_cast
  rw [abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1)]

/-- At `x = 0` every tail term of weight `s + 1 ≥ 1` vanishes. -/
theorem tailTerm_succ_zero (s m : ℕ) : tailTerm (s + 1) 0 m = 0 := by
  simp [tailTerm]

/-- The odd-index tail terms of `T₀`: `tailTerm 0 x (2i+1) = B_{2i+2} x^{2i+1}/(2i+2)!`. -/
theorem tailTerm_zero_odd (x : ℝ) (i : ℕ) :
    tailTerm 0 x (2 * i + 1) =
      (bernoulli (2 * i + 2) : ℝ) / ((2 * i + 2).factorial : ℝ) * x ^ (2 * i + 1) := by
  unfold tailTerm zetaNeg
  have ho : Odd (2 * i + 1) := ⟨i, rfl⟩
  rw [add_zero, show 2 * i + 1 + 1 = 2 * i + 2 by ring,
    show (2 * i + 2).factorial = (2 * i + 2) * (2 * i + 1).factorial from Nat.factorial_succ _]
  push_cast
  rw [ho.neg_pow]; simp only [one_pow]
  have : ((2 * i + 1).factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  have he : (-1 : ℝ) ^ (2 * i) = 1 := Even.neg_one_pow ⟨i, by ring⟩
  field_simp
  linear_combination ((bernoulli (2 * i + 2) : ℝ) * x * x ^ (2 * i) * 2 * ((i : ℝ) + 1)) * he

/-- **Odd Bernoulli coefficients vanish.** For even `m ≥ 2` the tail coefficient `ζ(−m)` is
zero (the trivial zeros of `ζ`). -/
theorem zetaNeg_even_eq_zero {m : ℕ} (hm : Even m) (h2 : 2 ≤ m) : zetaNeg m = 0 := by
  obtain ⟨j, rfl⟩ := hm
  rw [zetaNeg, bernoulli_eq_bernoulli'_of_ne_one (by omega),
    bernoulli'_eq_zero_of_odd ⟨j, by ring⟩ (by omega)]
  simp

end BernoulliJet
end Polylog
