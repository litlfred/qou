/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.TemperleyLiebSpinChainTwo
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The spin-chain Markov trace: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.Observations.QCltMarkovJonesSymmetric`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its
old name and namespace; the transcendental module imports this one and keeps the real
representation, the weighted trace and the spectral theorem.

* `put_self`, `put_eq_iff`, `put_agree_comm`: combinatorics of the site update `put` on spin
  configurations `τ : Fin (n+1) → Fin 2` (no ring; unchanged).
* `two_le_delta`, `delta_ne_zero`: `2 ≤ δ` and `δ ≠ 0` for `δ = q + q⁻¹`, `q > 0`, restated from
  `ℝ` to a strictly ordered commutative ring, with `q⁻¹` written `Ring.inverse q` and `q` a unit
  (over `ℝ`, `0 < q` makes `q` a unit and `Ring.inverse q = q⁻¹`). The proof is the identity
  `q + q⁻¹ − 2 = (q − 1)² q⁻¹` with `q⁻¹ > 0`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltMarkovJonesSymmetric

open QOU.MathlibExt.TemperleyLiebSpinChainTwo

section SpinSymm

variable {n : ℕ}

theorem put_self (τ : Spin n) (i : Fin n) : put τ i (τ i.castSucc) (τ i.succ) = τ := by
  funext t
  simp only [put, Function.update_apply]
  split_ifs with h1 h2 <;> simp_all

theorem put_eq_iff (a b : Spin n) (i : Fin n) (x y : Fin 2) :
    put a i x y = b ↔
      (b i.castSucc = x ∧ b i.succ = y ∧ put b i (a i.castSucc) (a i.succ) = a) := by
  constructor
  · rintro rfl
    refine ⟨put_castSucc _ _ _ _, put_succ _ _ _ _, ?_⟩
    rw [put_put, put_self]
  · rintro ⟨hx, hy, h⟩
    rw [← h, put_put, ← hx, ← hy, put_self]

theorem put_agree_comm (a b : Spin n) (i : Fin n) :
    put b i (a i.castSucc) (a i.succ) = a ↔ put a i (b i.castSucc) (b i.succ) = b := by
  rw [put_eq_iff a b i]
  simp

end SpinSymm

section Delta

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q δ : R}

/-- **AM–GM for `δ = q + q⁻¹`**: `2 ≤ δ` for a positive unit `q`. -/
theorem two_le_delta (hq : 0 < q) (hu : IsUnit q) (hδ : δ = q + Ring.inverse q) : 2 ≤ δ := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  have hi : 0 < Ring.inverse q := by
    by_contra h
    push_neg at h
    have : q * Ring.inverse q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le h
    rw [e] at this
    exact absurd this (not_le.mpr one_pos)
  have key : δ - 2 = (q - 1) ^ 2 * Ring.inverse q := by
    rw [hδ]; linear_combination (2 - q) * e
  have : 0 ≤ (q - 1) ^ 2 * Ring.inverse q := mul_nonneg (sq_nonneg _) hi.le
  linarith

theorem delta_ne_zero (hq : 0 < q) (hu : IsUnit q) (hδ : δ = q + Ring.inverse q) : δ ≠ 0 := by
  have := two_le_delta hq hu hδ; intro h; rw [h] at this; linarith

end Delta

end QOU.Observations.QCltMarkovJonesSymmetric
