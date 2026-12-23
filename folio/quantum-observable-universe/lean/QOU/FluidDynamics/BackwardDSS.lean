import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# Backward discretely self-similar fields: the scaling group

Bean qou-8wbk. The algebra behind `QOU.Transcendental.FluidDynamics.DSSSingularSet`, over any
ordered commutative ring of scalars acting on space and on values. A field that is self-similar with factor `L` is self-similar
with every power of `L`, and with the inverse of `L` when `L` is a unit.
-/

namespace QOU.FluidDynamics

variable {K E F : Type*} [CommRing K] [PartialOrder K] [IsStrictOrderedRing K]
  [Add E] [MulAction K E] [MulAction K F]

/-- `u` is backward discretely self-similar about `(T, x₀)` with factor `L`:
`L · u(T - L²(T - t), x₀ + L y) = u(t, x₀ + y)` for `t < T`. -/
def IsBackwardDSS (u : K → E → F) (L T : K) (x₀ : E) : Prop :=
  ∀ t < T, ∀ y : E, L • u (T - L ^ 2 * (T - t)) (x₀ + L • y) = u t (x₀ + y)

namespace IsBackwardDSS

variable {u : K → E → F} {L M T : K} {x₀ : E}

/-- Self-similarity factors multiply. -/
theorem mul (hM : IsBackwardDSS u M T x₀) (hL : IsBackwardDSS u L T x₀) (hL0 : 0 < L) :
    IsBackwardDSS u (M * L) T x₀ := by
  intro t ht y
  have ht' : T - L ^ 2 * (T - t) < T := sub_lt_self _ (mul_pos (pow_pos hL0 2) (sub_pos.2 ht))
  rw [← hL t ht y, ← hM _ ht' (L • y), smul_smul, smul_smul, mul_comm L M]
  congr 2; ring

/-- Every natural power of a self-similarity factor is one. -/
theorem pow (hL : IsBackwardDSS u L T x₀) (hL0 : 0 < L) (n : ℕ) :
    IsBackwardDSS u (L ^ n) T x₀ := by
  induction n with
  | zero => intro t _ y; simp
  | succ n ih => rw [pow_succ]; exact ih.mul hL hL0

/-- The inverse of a self-similarity factor is one. -/
theorem of_mul_eq_one (hL : IsBackwardDSS u L T x₀) (hM : 0 < M) (e : L * M = 1) :
    IsBackwardDSS u M T x₀ := by
  intro t ht y
  have ht' : T - M ^ 2 * (T - t) < T := sub_lt_self _ (mul_pos (pow_pos hM 2) (sub_pos.2 ht))
  have h1 := hL _ ht' (M • y)
  rw [← h1, smul_smul, smul_smul, mul_comm M L, e, one_smul, one_smul]
  congr 1
  linear_combination (-(T - t) * (L * M + 1)) * e

end IsBackwardDSS

end QOU.FluidDynamics
