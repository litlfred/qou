import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.ZMod.Basic

/-!
# A weight on heights that lie on a circle

In the one-point picture of a closed thread the highest pass can be brought to the bottom. So the
`p` heights lie on a circle, `ZMod p`. If each level carries the same unit `u`, then `u ^ p = 1`, and
the sum of the weights is killed by `u - 1`.

* `weight_shift`: `n` levels multiply the weight by `u ^ n`.
* `level_has_finite_order`: once round the circle gives `u ^ p = 1`.
* `sum_of_levels_vanishes`: `(u - 1) * (1 + u + … + u ^ (p-1)) = 0`.

That the top pass can be brought to the bottom is not proved here.
-/

namespace QOU.StandardModel.HeightsOnACircle

open Finset

/-- `n` levels multiply the weight by `u ^ n`. -/
theorem weight_shift {G : Type*} [CommGroup G] {p : ℕ} (w : ZMod p → G) (u : G)
    (h : ∀ i, w (i + 1) = u * w i) (i : ZMod p) (n : ℕ) : w (i + n) = u ^ n * w i := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.cast_succ, ← add_assoc, h, ih, pow_succ', mul_assoc]

/-- A weight with the same step at every level of a circle of `p` levels has `u ^ p = 1`. -/
theorem level_has_finite_order {G : Type*} [CommGroup G] {p : ℕ} (w : ZMod p → G) (u : G)
    (h : ∀ i, w (i + 1) = u * w i) : u ^ p = 1 := by
  have e := weight_shift w u h 0 p
  rw [ZMod.natCast_self, add_zero] at e
  exact (mul_eq_right.1 e.symm)

/-- Then `u - 1` kills the sum of the weights of the levels. -/
theorem sum_of_levels_vanishes {R : Type*} [CommRing R] {p : ℕ} (w : ZMod p → Rˣ) (u : Rˣ)
    (h : ∀ i, w (i + 1) = u * w i) : ((u : R) - 1) * ∑ i ∈ range p, (u : R) ^ i = 0 := by
  rw [mul_geom_sum, ← Units.val_pow_eq_pow_val, level_has_finite_order w u h, Units.val_one, sub_self]

end QOU.StandardModel.HeightsOnACircle
