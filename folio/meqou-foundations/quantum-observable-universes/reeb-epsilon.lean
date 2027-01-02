import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# QOU.AlgebraicSubstrate.ReebEpsilon — The Reeb infinitesimal `ε`

The Reeb infinitesimal is a **scalar**: a positive infinitesimal `ε` of an ordered commutative
ring `K`, here a positive element with `n ε < 1` for every natural number `n`. It is the amount by
which the unit `u = 1 + ε` of a Reeb step `φ_u` differs from `1`. The operator that belongs to it
is the categorical Reeb derivation `ξ_u = φ_u - id`, which acts on an element of weight `n` by the
scalar `u^n - 1`.

* `ReebEpsilon`: the definition;
* `ReebEpsilon.lt_of_one_le_mul`: `n ε < λ` for every `λ` that is not itself infinitesimal;
* `ReebEpsilon.derivation_weights`: on weight `n` the derivation acts by a number `c_n` with
  `n ε ≤ c_n ≤ n ε + n² ε²`, which is positive, zero or negative with `n`;
* `ReebEpsilon.isEmpty_of_archimedean`: an archimedean ring, such as `ℝ`, has no Reeb
  infinitesimal.

The derivation itself is not a positive infinitesimal. It kills the unit, and it acts on
negative weights by negative numbers.

LaTeX label: `def:reeb-epsilon`.

## References

- [conway1976] Conway, *On Numbers and Games*, Academic Press.
- [gonshor1986] Gonshor, *An Introduction to the Theory of Surreal Numbers*.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate

universe u

/-- **ReebEpsilon**: a positive infinitesimal of an ordered commutative ring.

    LaTeX: `\label{def:reeb-epsilon}` -/
-- Ref: [conway1976] On Numbers and Games
structure ReebEpsilon (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The infinitesimal `ε`. -/
  epsilon : K
  /-- `ε` is positive. -/
  epsilon_pos : 0 < epsilon
  /-- No multiple of `ε` reaches `1`. -/
  nat_mul_lt_one : ∀ n : ℕ, (n : K) * epsilon < 1

namespace ReebEpsilon

variable {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (E : ReebEpsilon K)

/-- Multiples of `ε` stay below every `l` that has a multiple of size at least `1`, for example
below every positive real number. -/
theorem lt_of_one_le_mul {l : K} {m : ℕ} (hl : 1 ≤ m * l) (n : ℕ) : n * E.epsilon < l := by
  have h1 := E.nat_mul_lt_one (m * n)
  push_cast at h1
  have hm : (0 : K) ≤ m := Nat.cast_nonneg m
  by_contra h
  have := mul_le_mul_of_nonneg_left (not_lt.1 h) hm
  linarith [mul_assoc (m : K) n E.epsilon]

/-- `(1 + ε)^n ≤ 1 + n ε + n² ε²`. -/
theorem pow_le (n : ℕ) :
    (1 + E.epsilon) ^ n ≤ 1 + n * E.epsilon + (n * E.epsilon) ^ 2 := by
  have hε := E.epsilon_pos
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := mul_le_mul_of_nonneg_right ih (by linarith : 0 ≤ 1 + E.epsilon)
    have h2 := E.nat_mul_lt_one n
    have hn : (0 : K) ≤ n := Nat.cast_nonneg n
    rw [pow_succ]
    push_cast
    have h3 : (n * E.epsilon) * (n * E.epsilon) * E.epsilon ≤ n * E.epsilon * E.epsilon := by
      have : 0 ≤ n * E.epsilon * E.epsilon := by positivity
      nlinarith
    nlinarith [mul_nonneg hn (mul_pos hε hε).le, mul_pos hε hε]

/-- **Weight `n`**: `ξ_u` acts by `(1 + ε)^n - 1`, which lies in `[n ε, n ε + n² ε²]`. -/
theorem weight_pos (n : ℕ) : n * E.epsilon ≤ (1 + E.epsilon) ^ n - 1 ∧
    (1 + E.epsilon) ^ n - 1 ≤ n * E.epsilon + (n * E.epsilon) ^ 2 := by
  have hε := E.epsilon_pos
  have h1 := one_add_mul_le_pow (show (-2 : K) ≤ E.epsilon by linarith) n
  have h2 := E.pow_le n
  constructor <;> linarith

/-- **Weight `-n`**: with `v` the inverse of `1 + ε`, `ξ_u` acts by `v^n - 1`, which lies in
`[-n ε, -n ε + n² ε²]`. -/
theorem weight_neg {v : K} (hv : (1 + E.epsilon) * v = 1) (n : ℕ) :
    -(n * E.epsilon) ≤ v ^ n - 1 ∧ v ^ n - 1 ≤ -(n * E.epsilon) + (n * E.epsilon) ^ 2 := by
  have hε := E.epsilon_pos
  have hv0 : 0 < v :=
    pos_of_mul_pos_right (by rw [hv]; exact one_pos) (by linarith : (0 : K) ≤ 1 + E.epsilon)
  have hv1 : v ≤ 1 := by nlinarith
  have h1 : 1 - n * E.epsilon ≤ v ^ n := by
    have h := one_add_mul_le_pow (show (-2 : K) ≤ v - 1 by linarith) n
    have hle : -E.epsilon ≤ v - 1 := by nlinarith
    have := mul_le_mul_of_nonneg_left hle (Nat.cast_nonneg (α := K) n)
    rw [add_sub_cancel] at h
    linarith
  refine ⟨by linarith, ?_⟩
  have h2 : (1 + n * E.epsilon) * v ^ n ≤ 1 := by
    have := mul_le_mul_of_nonneg_right
      (one_add_mul_le_pow (show (-2 : K) ≤ E.epsilon by linarith) n) (pow_pos hv0 n).le
    rwa [← mul_pow, hv, one_pow] at this
  have hn : (0 : K) ≤ n * E.epsilon := by positivity
  nlinarith [mul_le_mul_of_nonneg_left h1 hn]

/-- **`prop:reeb-derivation-weights`.** Let `u = 1 + ε` be a unit. On weight `n` the derivation
`φ_u - id` acts by `u^n - 1`.

1. This number is `n ε` up to an error between `0` and `n² ε²`.
2. It is positive for `n > 0` and negative for `n < 0`. For `n = 0` it is `0`.
3. If `K` is archimedean there is no Reeb infinitesimal, so this does not happen over `ℝ`. -/
theorem derivation_weights (u : Kˣ) (hu : (u : K) = 1 + E.epsilon) :
    (∀ n : ℤ, n * E.epsilon ≤ ((u ^ n : Kˣ) : K) - 1 ∧
      ((u ^ n : Kˣ) : K) - 1 ≤ n * E.epsilon + (n * E.epsilon) ^ 2) ∧
    (∀ n : ℤ, 0 < n → 0 < ((u ^ n : Kˣ) : K) - 1) ∧ ((u ^ (0 : ℤ) : Kˣ) : K) - 1 = 0 ∧
    (∀ n : ℤ, n < 0 → ((u ^ n : Kˣ) : K) - 1 < 0) ∧ ¬ Archimedean K := by
  have hε := E.epsilon_pos
  have key : ∀ n : ℤ, n * E.epsilon ≤ ((u ^ n : Kˣ) : K) - 1 ∧
      ((u ^ n : Kˣ) : K) - 1 ≤ n * E.epsilon + (n * E.epsilon) ^ 2 := fun n => by
    obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
    · have := E.weight_pos m
      rw [zpow_natCast, Units.val_pow_eq_pow_val, hu]
      exact_mod_cast this
    · have := E.weight_neg (v := ((u⁻¹ : Kˣ) : K)) (by rw [← hu]; exact u.mul_inv) m
      rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
      push_cast
      rw [neg_mul, neg_sq]
      exact this
  refine ⟨key, fun n hn => ?_, by simp, fun n hn => ?_, fun h => ?_⟩
  · have h1 : (0 : K) < n := by exact_mod_cast hn
    exact (mul_pos h1 hε).trans_le (key n).1
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = -(m : ℤ) := ⟨n.natAbs, by omega⟩
    have h2 := (key (-(m : ℤ))).2
    have hm : (1 : K) ≤ m := by exact_mod_cast (by omega : 1 ≤ m)
    have h3 := E.nat_mul_lt_one m
    push_cast at h2 ⊢
    have h4 : 0 < (m : K) * E.epsilon := by positivity
    nlinarith
  · obtain ⟨n, hn⟩ := h.arch (1 : K) hε
    rw [nsmul_eq_mul] at hn
    exact absurd (E.nat_mul_lt_one n) (not_lt.2 hn)

/-- **An archimedean ordered ring has no Reeb infinitesimal**; in particular `ℝ` has none. -/
theorem isEmpty_of_archimedean [Archimedean K] : IsEmpty (ReebEpsilon K) :=
  ⟨fun E => by
    obtain ⟨n, hn⟩ := Archimedean.arch (1 : K) E.epsilon_pos
    rw [nsmul_eq_mul] at hn
    exact absurd (E.nat_mul_lt_one n) (not_lt.2 hn)⟩

end ReebEpsilon

end QOU.AlgebraicSubstrate
