import Mathlib.NumberTheory.Bernoulli
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity

/-!
# The rational Bernoulli coefficients `ζ(−m) = (−1)^m B_{m+1}/(m+1)`

Moved out of `QOU.Transcendental.Core.PolylogBernoulliCoeff` (per-theorem strangler, bean
`qou-tnz0`); names, namespace `Polylog.BernoulliJet` and statements unchanged. Both are statements
about `ℚ` and Mathlib's `bernoulli`; no real number, limit or factorial inverse enters.

* `zetaNeg m = (−1)^m B_{m+1}/(m+1)`, the value of `ζ` at `−m` (as a rational number).
* `zetaNeg_even_eq_zero`: `ζ(−m) = 0` for even `m ≥ 2` (the trivial zeros).

-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §7.
-/

set_option autoImplicit false

namespace Polylog
namespace BernoulliJet

/-- `ζ(−m)` as a rational number: `(−1)^m B_{m+1}/(m+1)`. -/
def zetaNeg (m : ℕ) : ℚ := (-1) ^ m * bernoulli (m + 1) / (m + 1)

/-- **Odd Bernoulli coefficients vanish.** For even `m ≥ 2` the tail coefficient `ζ(−m)` is
zero (the trivial zeros of `ζ`). -/
theorem zetaNeg_even_eq_zero {m : ℕ} (hm : Even m) (h2 : 2 ≤ m) : zetaNeg m = 0 := by
  obtain ⟨j, rfl⟩ := hm
  rw [zetaNeg, bernoulli_eq_bernoulli'_of_ne_one (by omega),
    bernoulli'_eq_zero_of_odd ⟨j, by ring⟩ (by omega)]
  simp

/-- `|ζ(−m)| = |B_{m+1}|/(m+1)`. -/
theorem abs_zetaNeg (m : ℕ) :
    |((zetaNeg m : ℚ) : ℝ)| = |(bernoulli (m + 1) : ℝ)| / ((m : ℝ) + 1) := by
  unfold zetaNeg
  push_cast
  rw [abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1)]

end BernoulliJet
end Polylog
