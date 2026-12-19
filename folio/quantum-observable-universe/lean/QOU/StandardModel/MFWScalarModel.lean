import QOU.StandardModel.MFWBraidedTraceDegree

/-!
# A one-dimensional model of the Markov-trace framework

The abstract results of `QOU.StandardModel.MFWBraidedTraceDegree` and
`QOU.StandardModel.MFWHomogeneousColumns` hold for any Hecke-type braid tower
with a Markov trace. This file shows that the hypotheses can all be met at once.

Let `q, z` be elements of a commutative ring with `q * q = z * q + 1`, so `q` is
an eigenvalue of the Hecke quadratic relation. Every generator `σ_i` acts on the
ring itself as multiplication by `q`. Far commutation and the braid relation
hold because the ring is commutative. For any `δ`, the maps
`G m x = δ ^ m * x` form a Markov trace with `a = q * δ`.

The model is degenerate: its trace factors through the scalar `q`, so it is not
the Ocneanu (HOMFLY) trace, whose existence is cited (Freyd–Yetter–Hoste–
Lickorish–Millett–Ocneanu 1985; Jones 1987). It shows only that the framework's
axioms are consistent.
-/

namespace QOU.StandardModel.MFWBraidedTraceDegree

variable {R : Type*} [CommRing R]

/-- The scalar tower: every generator is the scalar `q`. -/
def scalarTower (q z : R) (hq : q * q = z * q + 1) : HeckeTower R R where
  z := z
  σ := fun _ => q
  quad := fun _ => by simp [smul_eq_mul, hq]
  far := fun _ _ _ => mul_comm q q
  braid := fun _ => rfl

/-- The scalar Markov trace `G m x = δ ^ m * x`, with `a = q * δ`. -/
def scalarTrace (q z δ : R) (hq : q * q = z * q + 1) :
    MarkovTrace (scalarTower q z hq) where
  G := fun m x => δ ^ m * x
  a := q * δ
  δ := δ
  map_add := fun m x y => mul_add _ _ _
  map_smul := fun m r x => by simp [smul_eq_mul]; ring
  map_one := by simp
  close_id := fun m x _ => by simp [pow_succ]; ring
  close_sigma := fun m x y _ _ => by simp [scalarTower, pow_succ]; ring

/-- In the scalar model the closure parameters are related by `a = q δ`. -/
theorem scalarTrace_a (q z δ : R) (hq : q * q = z * q + 1) :
    (scalarTrace q z δ hq).a = q * (scalarTrace q z δ hq).δ := rfl

end QOU.StandardModel.MFWBraidedTraceDegree
