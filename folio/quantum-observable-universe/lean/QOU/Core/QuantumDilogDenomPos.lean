import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Linarith

/-!
# The Φ_q denominators are positive (algebraic, ring-first)

Algebraic half of `quantumDilog_converges_pos`
(`QOU/Transcendental/MassTheory/PhiQConvergence/QuantumDilogPositive.lean`), moved out of the
transcendental module under the per-theorem strangler (`qou-lean-rules` §7e).

The factors of `Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)⁻¹` have denominators `1 - u^{k+1} z`, where
`u = q⁻¹`. Positivity of these denominators needs no limit and no field: it holds in any
strictly ordered commutative ring for an element `u` with `u * q = 1`. The reason is a chain of
comparisons. Since `u > 0` and `q > 1`, `u = u · 1 < u · q = 1`, so every power `u^{k+1}` is at
most `u`. Then `u^{k+1} z ≤ u^{k+1} |z| ≤ u |z| < u q = 1`, because `|z| < q`.
-/

namespace QOU.MassEndomorphism.PhiQConvergence

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The Φ_q denominators are positive.** In a strictly ordered commutative ring, let `u` be a
positive inverse of `q` (`u * q = 1`) with `1 < q`, and let `|z| < q`. Then for every `k`,
`0 < 1 - u^{k+1} z`. Over `ℝ` with `u = q⁻¹` this is the positivity of every factor
`(1 - q^{-(k+1)} z)⁻¹` of the quantum dilogarithm. -/
theorem quantumDilog_denom_pos {q u z : R} (huq : u * q = 1) (hu : 0 < u) (hq : 1 < q)
    (hz : |z| < q) (k : ℕ) : 0 < 1 - u ^ (k + 1) * z := by
  -- `u < 1`: multiply `1 < q` by `u > 0`.
  have hu1 : u ≤ 1 := by
    have := mul_lt_mul_of_pos_left hq hu
    rw [mul_one, huq] at this
    exact this.le
  have hpow : u ^ (k + 1) ≤ u := pow_le_of_le_one hu.le hu1 (Nat.succ_ne_zero k)
  have h1 : u ^ (k + 1) * z ≤ u ^ (k + 1) * |z| :=
    mul_le_mul_of_nonneg_left (le_abs_self z) (pow_nonneg hu.le _)
  have h2 : u ^ (k + 1) * |z| ≤ u * |z| := mul_le_mul_of_nonneg_right hpow (abs_nonneg z)
  have h3 : u * |z| < u * q := mul_lt_mul_of_pos_left hz hu
  linarith

end QOU.MassEndomorphism.PhiQConvergence
