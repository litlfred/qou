/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.ReadingThreeChebyshevPeriod
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.IntervalCases

/-!
# The reading-3 single-strand constraint is the `q → 1` reading, not the crystal (`q → 0`) one

The reading-3 ILP has a single-strand constraint `0 ≤ c_k(s)`, with `c` the Chebyshev sequence of
`ReadingThreeChebyshevPeriod` (`c₀ = 2`, `c₁ = −s`, `c_{k+2} = −s c_{k+1} − c_k`) and
`s = q² − 1 + q⁻² = 1 + (q − q⁻¹)²` (`s_eq`).

* `q = 1` (`s = 1`): `0 ≤ c_k ↔ 3 ∣ k` (`cheb_at_one_nonneg_iff`, from the corpus period-three
  lemma). This is the `k ≡ 0 (mod 3)` cone.
* Crystal regime `|q − q⁻¹| ≥ 1`, i.e. `s ≥ 2` (every `q` close enough to `0` or `∞`; the
  `q`-adic leading term, the same limit in which Kuniba–Okado's 3D R becomes the combinatorial R):
  the sign of `c_k` is `(−1)^k` (`cheb_alt_ge`), so `0 ≤ c_k ↔ k` even (`cheb_sign_crystal`).
* They disagree at `k = 3`, the `k` of the ILP optimum (`k3_readings_disagree`).

So the ILP is a hybrid: its **cost** is the crystal leading exponent of `Z(q) = Σ q^{−cost}`
(PR #11348, P1), but its **constraints** are the `q → 1` reading of the character polynomials.
They do not tropicalise from `q = 0` leading terms. The companion probe
`computations/probes/ko_3d_r/reading3_limit_readings.py` checks the full 1944-state ILP: the
`q = 0` and `q = ∞` leading-term readings give the same 27 states (`k` even, `m = (2,2)`), which
exclude both ILP optima; the `q = 1` reading gives 72 states; `q₀` gives the 40 of the audit.

Over a generic strictly ordered commutative ring `K` (`q⁻¹ = Ring.inverse q`, `q` a unit); no `sorry`, no axiom, no measured value.
-/

namespace QOU.MassTheory.ReadingThreeCrystalSign

open QOU.MassTheory.ReadingThreeChebyshev

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `s = q² − 1 + q⁻² = 1 + (q − q⁻¹)²`: `s ≥ 1`, `s = 1` iff `q = ±1`, and `s ≥ 2` iff
`|q − q⁻¹| ≥ 1`. -/
theorem s_eq (q : K) (hq : IsUnit q) :
    q ^ 2 - 1 + Ring.inverse q ^ 2 = 1 + (q - Ring.inverse q) ^ 2 := by
  linear_combination 2 * Ring.mul_inverse_cancel q hq

/-- **`q = 1` reading: `0 ≤ c_k(1) ↔ 3 ∣ k`.** -/
theorem cheb_at_one_nonneg_iff (k : ℕ) : 0 ≤ cheb (1 : K) k ↔ 3 ∣ k := by
  obtain ⟨n, r, hr, rfl⟩ : ∃ n r, r < 3 ∧ k = 3 * n + r :=
    ⟨k / 3, k % 3, Nat.mod_lt _ (by norm_num), (Nat.div_add_mod k 3).symm⟩
  obtain ⟨h0, h1, h2⟩ := cheb_one_mod_three (R := K) n
  interval_cases r
  · simp only [Nat.add_zero, h0]; constructor
    · intro _; exact Dvd.intro n rfl
    · intro _; norm_num
  · simp only [h1]; constructor
    · intro h; norm_num at h
    · intro h; omega
  · simp only [h2]; constructor
    · intro h; norm_num at h
    · intro h; omega

/-- In the crystal regime `s ≥ 2`, `u_k = (−1)^k c_k` is `≥ 2` and non-decreasing. -/
theorem cheb_alt_ge (s : K) (hs : 2 ≤ s) (k : ℕ) :
    2 ≤ (-1) ^ k * cheb s k ∧ (-1) ^ k * cheb s k ≤ (-1) ^ (k + 1) * cheb s (k + 1) := by
  induction k with
  | zero =>
    simp only [pow_zero, one_mul, zero_add, pow_one, cheb]
    constructor <;> linarith
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have hrec : (-1 : K) ^ (k + 2) * cheb s (k + 2)
        = s * ((-1) ^ (k + 1) * cheb s (k + 1)) - (-1) ^ k * cheb s k := by
      rw [cheb_succ_succ]; simp only [pow_succ]; ring
    refine ⟨by linarith, ?_⟩
    rw [hrec]
    nlinarith

/-- **Crystal reading: `0 ≤ c_k(s) ↔ k` even, for `s ≥ 2`.** -/
theorem cheb_sign_crystal (s : K) (hs : 2 ≤ s) (k : ℕ) : 0 ≤ cheb s k ↔ Even k := by
  have h := (cheb_alt_ge s hs k).1
  rcases Nat.even_or_odd k with he | ho
  · rw [he.neg_one_pow, one_mul] at h
    exact ⟨fun _ => he, fun _ => by linarith⟩
  · rw [ho.neg_one_pow] at h
    exact ⟨fun h0 => absurd h0 (by linarith), fun he => absurd ho (Nat.not_odd_iff_even.mpr he)⟩

/-- **The two readings disagree at `k = 3`.** -/
theorem k3_readings_disagree (s : K) (hs : 2 ≤ s) : 0 ≤ cheb (1 : K) 3 ∧ cheb s 3 < 0 := by
  refine ⟨(cheb_at_one_nonneg_iff 3).2 (by norm_num), ?_⟩
  by_contra h
  have := (cheb_sign_crystal s hs 3).1 (not_lt.mp h)
  exact absurd this (by decide)

end QOU.MassTheory.ReadingThreeCrystalSign
