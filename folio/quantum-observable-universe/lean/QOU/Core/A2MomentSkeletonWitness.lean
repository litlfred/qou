import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The A2 moment-skeleton witness, over an ordered commutative ring

Core part of `QOU.Transcendental.BraidsAndKnots.YoungDiagramKernelA2MomentSkeleton`
(bean `qou-tnz3`). The witness is the signed measure with integer weights `97, −99, 2` on the
points `1, 2, 100`. Its total mass is `0` and every moment `M_k = Σ w_i p_i^k`, `k ≥ 1`, is
positive. Both facts hold in every ordered commutative ring, because they are statements about
integers. Only the logarithmic moment, `Σ w_i log p_i < 0`, needs the reals, and it stays in
the Transcendental module.
-/

namespace QOU.Core.A2MomentSkeletonWitness

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The witness weights on the points `1, 2, 100`. -/
def w : Fin 3 → R
  | 0 => 97
  | 1 => -99
  | 2 => 2

/-- The witness support. -/
def pt : Fin 3 → ℕ
  | 0 => 1
  | 1 => 2
  | 2 => 100

theorem pt_pos : ∀ i : Fin 3, 1 ≤ pt i := by decide

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem moment_zero : ∑ i, (w i : R) = 0 := by
  simp only [Fin.sum_univ_three, w]; ring

theorem moment_pos (k : ℕ) (hk : 1 ≤ k) : 0 < ∑ i, (w i : R) * (pt i : R) ^ k := by
  simp only [Fin.sum_univ_three, w, pt]
  push_cast
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have h2 : (0 : R) < 2 ^ j := by positivity
  have h50 : (1 : R) ≤ 50 ^ j := one_le_pow₀ (by norm_num)
  have h100 : (100 : R) ^ (j + 1) = 100 * (50 ^ j * 2 ^ j) := by
    rw [pow_succ, ← mul_pow]; norm_num; ring
  rw [h100, one_pow, pow_succ]
  have key : (2 : R) ^ j ≤ 50 ^ j * 2 ^ j := le_mul_of_one_le_left h2.le h50
  nlinarith [key, h2]

end QOU.Core.A2MomentSkeletonWitness
