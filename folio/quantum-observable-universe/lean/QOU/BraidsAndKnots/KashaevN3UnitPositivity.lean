import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Kashaev N = 3 unit-part positivity (bean `qou-pc7n`)

Let `λ + λ⁻¹ = 5`, so `λ = (5 + √21)/2`. This file proves, exactly and over `ℤ`,
that for every integer `m`

    λ^m + λ^{-m} − 2 − 2m² ≥ 0,

with equality only at `m = 0`.

**Scope.** This covers ONLY the `N = 3` unit-part reduction in bean `qou-pc7n`.
It is NOT the full `8_18` / `10_123` positivity statement, which remains open.

Route: `L m := λ^m + λ^{-m}` satisfies `L 0 = 2`, `L 1 = 5`,
`L (m+2) = 5 L (m+1) − L m` and `L (−m) = L m`, so the claim is the integer
inequality `2 + 2 m² ≤ L m` for `m : ℕ` (`two_add_two_sq_le_lucas5`), and the
negative-`m` case follows from symmetry of the bridge
(`lucas5_bridge_zpow`). The bridge is stated over a generic `[CommRing R]` with `λ : Rˣ` (§7c).
-/

namespace QOU.BraidsAndKnots

/-- The trace sequence `L m = λ^m + λ^{-m}` for `λ + λ⁻¹ = 5`, as an integer
recurrence: `L 0 = 2`, `L 1 = 5`, `L (m+2) = 5 L (m+1) − L m`. -/
def lucas5 : ℕ → ℤ
  | 0 => 2
  | 1 => 5
  | (n + 2) => 5 * lucas5 (n + 1) - lucas5 n

@[simp] lemma lucas5_zero : lucas5 0 = 2 := rfl
@[simp] lemma lucas5_one : lucas5 1 = 5 := rfl
lemma lucas5_succ_succ (n : ℕ) :
    lucas5 (n + 2) = 5 * lucas5 (n + 1) - lucas5 n := rfl

/-- Joint induction: `L` is at least `2 + 2m²` and its increments are at least
`4m + 3`. -/
lemma lucas5_bounds (m : ℕ) :
    2 + 2 * (m : ℤ) ^ 2 ≤ lucas5 m ∧
      lucas5 m + 4 * (m : ℤ) + 3 ≤ lucas5 (m + 1) := by
  induction m with
  | zero => simp
  | succ n ih =>
    obtain ⟨h1, h2⟩ := ih
    refine ⟨?_, ?_⟩
    · push_cast; nlinarith
    · rw [lucas5_succ_succ]; push_cast
      have hn : (0 : ℤ) ≤ n := Int.natCast_nonneg n
      nlinarith

/-- **N = 3 unit-part positivity** (bean `qou-pc7n`): `2 + 2m² ≤ L m` for every
`m : ℕ`, i.e. `λ^m + λ^{-m} − 2 − 2m² ≥ 0`. Equality holds at `m = 0`. -/
theorem two_add_two_sq_le_lucas5 (m : ℕ) : 2 + 2 * (m : ℤ) ^ 2 ≤ lucas5 m :=
  (lucas5_bounds m).1

/-- The inequality is strict for `m ≥ 1`. -/
theorem two_add_two_sq_lt_lucas5 {m : ℕ} (hm : 1 ≤ m) :
    2 + 2 * (m : ℤ) ^ 2 < lucas5 m := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  obtain ⟨h1, h2⟩ := lucas5_bounds n
  have hn : (0 : ℤ) ≤ n := Int.natCast_nonneg n
  push_cast; nlinarith

/-- **Bridge** over a generic commutative ring: if `λ` is a unit with `λ + λ⁻¹ = 5` then
`λ^n + λ⁻¹^n = L n`. (Over a field, `λ` a unit is `λ ≠ 0`.) -/
theorem lucas5_bridge {R : Type*} [CommRing R] {l : Rˣ}
    (h5 : (l : R) + ↑l⁻¹ = 5) (n : ℕ) :
    (l : R) ^ n + (↑l⁻¹ : R) ^ n = (lucas5 n : R) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => norm_num
    | 1, _ => simpa using h5
    | (k + 2), ih =>
      have e1 := ih (k + 1) (by omega)
      have e0 := ih k (by omega)
      rw [lucas5_succ_succ]; push_cast
      rw [← e1, ← e0, ← h5]
      have h1 : (l : R) * ↑l⁻¹ = 1 := Units.mul_inv l
      linear_combination (-((l : R) ^ k + (↑l⁻¹ : R) ^ k)) * h1

/-- Integer-exponent form of the bridge: for every `m : ℤ`,
`λ^m + λ^{-m} = L |m|`, so the positivity holds for all integers `m`. -/
theorem lucas5_bridge_zpow {R : Type*} [CommRing R] {l : Rˣ}
    (h5 : (l : R) + ↑l⁻¹ = 5) (m : ℤ) :
    ((l ^ m : Rˣ) : R) + ((l ^ (-m) : Rˣ) : R) = (lucas5 m.natAbs : R) := by
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg m
  · rw [Int.natAbs_natCast, zpow_neg, zpow_natCast, Units.val_pow_eq_pow_val, ← inv_pow,
      Units.val_pow_eq_pow_val]
    exact lucas5_bridge h5 n
  · rw [Int.natAbs_neg, Int.natAbs_natCast, neg_neg, zpow_neg, zpow_natCast,
      Units.val_pow_eq_pow_val, ← inv_pow, Units.val_pow_eq_pow_val, add_comm]
    exact lucas5_bridge h5 n

/-- Positivity for every integer `m`, stated with integer exponent. -/
theorem two_add_two_sq_le_lucas5_int (m : ℤ) :
    2 + 2 * m ^ 2 ≤ lucas5 m.natAbs := by
  have := two_add_two_sq_le_lucas5 m.natAbs
  rwa [Int.natAbs_sq] at this

end QOU.BraidsAndKnots
