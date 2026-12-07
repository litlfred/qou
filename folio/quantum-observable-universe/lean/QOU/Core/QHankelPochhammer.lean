import Mathlib.Tactic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Finite `q`-Pochhammer products and triangular-number steps, over a ring

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e; milestone `qou-tnz0`). Names and
namespace kept.

* `qPoch x Q n = ∏_{u < n} (1 - x Q^u)` over any commutative ring, with `qPoch_zero` and
  `qPoch_succ`;
* `qPoch_self_bounds`: over an ordered commutative ring, `0 < Q < 1` gives
  `(1 - Q)^n ≤ (Q; Q)_n`, `0 < (Q; Q)_n ≤ 1`;
* `two_dvd_succ_mul`, `tri_succ_eq`: the triangular-number step `(i+1)i/2 = i(i-1)/2 + i` in `ℕ`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Nuclear.QHankelReal

open Finset

/-- Finite `q`-Pochhammer product `(x; Q)_n = ∏_{u < n} (1 - x Q^u)`. -/
def qPoch {R : Type*} [CommRing R] (x Q : R) (n : ℕ) : R :=
  ∏ u ∈ range n, (1 - x * Q ^ u)

@[simp] theorem qPoch_zero {R : Type*} [CommRing R] (x Q : R) : qPoch x Q 0 = 1 := by
  simp [qPoch]

theorem qPoch_succ {R : Type*} [CommRing R] (x Q : R) (n : ℕ) :
    qPoch x Q (n + 1) = qPoch x Q n * (1 - x * Q ^ n) := by
  simp [qPoch, prod_range_succ]

theorem qPoch_self_bounds {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Q : R} (hQ0 : 0 < Q) (hQ1 : Q < 1) (n : ℕ) :
    (1 - Q) ^ n ≤ qPoch Q Q n ∧ 0 < qPoch Q Q n ∧ qPoch Q Q n ≤ 1 := by
  induction n with
  | zero => simp
  | succ k ih =>
      rcases ih with ⟨hle, hpos, hle1⟩
      rw [qPoch_succ]
      have hpow_le : Q * Q ^ k ≤ Q := by
        have hk : Q ^ k ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
        nlinarith
      have hpow_nonneg : 0 ≤ Q * Q ^ k := by positivity
      have hfac_ge : 1 - Q ≤ 1 - Q * Q ^ k := by linarith
      have hfac_pos : 0 < 1 - Q * Q ^ k := by linarith
      have hfac_le1 : 1 - Q * Q ^ k ≤ 1 := by linarith
      refine ⟨?_, mul_pos hpos hfac_pos, ?_⟩
      · rw [pow_succ]
        exact mul_le_mul hle hfac_ge (by linarith) (le_of_lt hpos)
      · nlinarith

theorem two_dvd_succ_mul (m : ℕ) : 2 ∣ (m + 1) * m := by
  rw [mul_comm]
  exact even_iff_two_dvd.mp (Nat.even_mul_succ_self m)

theorem tri_succ_eq (i : ℕ) : (i + 1) * i / 2 = i * (i - 1) / 2 + i := by
  rcases i with _ | m
  · simp
  · simp only [Nat.add_sub_cancel]
    rw [show (m + 1 + 1) * (m + 1) = (m + 1) * m + (m + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by positivity : 0 < 2)]

end QOU.Transcendental.Nuclear.QHankelReal
