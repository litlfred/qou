import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.IdealTetrahedronShapeCycle — the three shapes of one ideal tetrahedron

Algebraic lemmas behind `QOU.Transcendental.MassTheory.BlochWignerSymmetry`
(per-theorem transcendental strangler, bean `qou-tnz6`, hyperbolic-volume family).

An ideal tetrahedron of shape `z` has three shape parameters, one per pair of opposite
edges: `z`, `1/(1 − z)` and `1 − 1/z`. The order-3 map `w = 1 − 1/z` permutes them:

```
1 − w = 1/z          1/(1 − w) = z          1 − 1/w = 1/(1 − z)
```

There these were field identities over `ℂ`. Here they are stated over any commutative
ring `R`, for `z` with `z` and `1 − z` units (the admissible shapes, Suslin's ring form),
with `Ring.inverse` in place of `x⁻¹`. Over a field this is the same statement:
`Ring.inverse = Inv.inv` (`Ring.inverse_eq_inv'`) and a nonzero element is a unit.

* `one_sub_mobius`: `1 − (1 − z⁻¹) = z⁻¹` (no hypothesis);
* `inverse_one_sub_mobius`: `(1 − (1 − z⁻¹))⁻¹ = z` for a unit `z`;
* `one_sub_inverse_mobius`: `1 − (1 − z⁻¹)⁻¹ = (1 − z)⁻¹` when `z`, `1 − z` are units;
* `isUnit_mobius`, `isUnit_one_sub_mobius`: the rotated shape is again admissible.

The archimedean step of the family, that the hyperbolic volume of the tetrahedron is the
Bloch–Wigner value `D(z)` (step T3), is not here: `BlochWignerSymmetry` uses these
identities to show that `D` is invariant under the rotation.

No `sorry`, no axiom, no empirical input.

-- Ref: [thurston1978] ideal tetrahedra and their three shape parameters
-- Ref: [suslin1991] Trudy Mat. Inst. Steklova 183 (the ring form of the pre-Bloch group)
-/

namespace QOU.Core.IdealTetrahedronShapeCycle

variable {R : Type*} [CommRing R]

/-- `Ring.inverse a = b` from `a * b = 1` in a commutative ring. -/
theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have hu : a * b = 1 ∧ b * a = 1 := ⟨h, by rw [mul_comm]; exact h⟩
  exact Ring.inverse_unit ⟨a, b, hu.1, hu.2⟩

/-- Under `w = 1 − z⁻¹`, the "one minus" slot returns `z⁻¹`. -/
theorem one_sub_mobius (z : R) : 1 - (1 - Ring.inverse z) = Ring.inverse z := by ring

/-- Under `w = 1 − z⁻¹`, the second shape parameter returns `z` itself. -/
theorem inverse_one_sub_mobius {z : R} (hz : IsUnit z) :
    Ring.inverse (1 - (1 - Ring.inverse z)) = z := by
  rw [one_sub_mobius]
  exact inverse_eq_of_mul_eq_one (Ring.inverse_mul_cancel z hz)

/-- `1 − z⁻¹` is a unit when `z` and `1 − z` are. -/
theorem isUnit_mobius {z : R} (hz : IsUnit z) (hz1 : IsUnit (1 - z)) :
    IsUnit (1 - Ring.inverse z) := by
  have hzi : z * Ring.inverse z = 1 := Ring.mul_inverse_cancel z hz
  have h1 : (1 - z) * Ring.inverse (1 - z) = 1 := Ring.mul_inverse_cancel _ hz1
  refine IsUnit.of_mul_eq_one (-(Ring.inverse (1 - z) * z)) ?_
  linear_combination Ring.inverse (1 - z) * hzi + h1

/-- Under `w = 1 − z⁻¹`, the third shape parameter returns `(1 − z)⁻¹`. -/
theorem one_sub_inverse_mobius {z : R} (hz : IsUnit z) (hz1 : IsUnit (1 - z)) :
    1 - Ring.inverse (1 - Ring.inverse z) = Ring.inverse (1 - z) := by
  have hzi : z * Ring.inverse z = 1 := Ring.mul_inverse_cancel z hz
  have h1 : (1 - z) * Ring.inverse (1 - z) = 1 := Ring.mul_inverse_cancel _ hz1
  rw [inverse_eq_of_mul_eq_one (b := -(Ring.inverse (1 - z) * z)) (by
    linear_combination Ring.inverse (1 - z) * hzi + h1)]
  linear_combination -h1

/-- `1 − w` is a unit for the rotated shape `w = 1 − z⁻¹`: it is `z⁻¹`. -/
theorem isUnit_one_sub_mobius {z : R} (hz : IsUnit z) :
    IsUnit (1 - (1 - Ring.inverse z)) := by
  rw [one_sub_mobius]
  exact IsUnit.of_mul_eq_one z (Ring.inverse_mul_cancel z hz)

/-- Under `u = (1 − z)⁻¹`, the second shape parameter `(1 − u)⁻¹` is `1 − z⁻¹`: the
tetrahedron rotated by `z ↦ 1/(1 − z)` has, as its second edge parameter, the third edge
parameter of the original. Over a field this is `1/(1 − 1/(1 − z)) = 1 − 1/z`. -/
theorem inverse_one_sub_inverse_one_sub {z : R} (hz : IsUnit z) (hz1 : IsUnit (1 - z)) :
    Ring.inverse (1 - Ring.inverse (1 - z)) = 1 - Ring.inverse z := by
  have ha : Ring.inverse (1 - z) * (1 - z) = 1 := Ring.inverse_mul_cancel _ hz1
  have hb : Ring.inverse z * z = 1 := Ring.inverse_mul_cancel _ hz
  apply inverse_eq_of_mul_eq_one
  linear_combination Ring.inverse z * ha + Ring.inverse (1 - z) * hb

end QOU.Core.IdealTetrahedronShapeCycle
