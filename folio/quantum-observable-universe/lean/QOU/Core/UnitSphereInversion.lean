import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

/-!
# QOU.Core.UnitSphereInversion — inversion in the unit sphere, algebraically

Algebraic lemmas extracted from `QOU.Transcendental.MassTheory.HyperbolicVolumeInversion`
(per-theorem transcendental strangler, bean `qou-tnz6`, hyperbolic-volume family). There
they were stated over `ℝ`. Here they hold over any commutative ring `R`, with
`Ring.inverse` for `x⁻¹` (over a field `Ring.inverse = Inv.inv`, `Ring.inverse_eq_inv'`).

For `x : Fin 3 → R` put `n(x) = x₀² + x₁² + x₂²` and `σ(x) = n(x)⁻¹ · x`.

* `nsq_inversion`: `n(σ x) = n(x)⁻¹` when `n(x)` is a unit;
* `inversion_inversion`: `σ (σ x) = x` when `n(x)` is a unit;
* `det_inversionMatrix`: the matrix `n⁻¹ I − 2 n⁻² x xᵀ` (the derivative of `σ` at `x`) has
  determinant `−n⁻³`. Over `ℝ` this is the Jacobian of the inversion; the identity itself
  is the matrix determinant lemma `det(s I + u vᵀ) = s³ + s² vᵀu`, a polynomial identity.
* Over an ordered commutative ring: `n(x) > 0` and `σ(x)₂ > 0` when `x₂ > 0`, so `σ`
  preserves the upper half-space.

The archimedean step of the source file, that `σ` preserves the hyperbolic volume
`dx dy dz / z³` (change of variables for the Lebesgue measure, step T3), stays there.

No `sorry`, no axiom, no empirical input.

-- Ref: [thurston1978] Ch. 1 (the upper half-space model and its isometries)
-/

namespace QOU.Core.UnitSphereInversion

variable {R : Type*} [CommRing R]

/-- Euclidean squared norm on `Fin 3 → R`. -/
def nsq (x : Fin 3 → R) : R := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2

/-- Inversion in the unit sphere: `σ(x) = n(x)⁻¹ · x`. -/
noncomputable def inversion (x : Fin 3 → R) : Fin 3 → R := Ring.inverse (nsq x) • x

theorem inversion_apply (x : Fin 3 → R) (j : Fin 3) :
    inversion x j = Ring.inverse (nsq x) * x j := by
  simp [inversion]

theorem inversion_apply_two (x : Fin 3 → R) : inversion x 2 = Ring.inverse (nsq x) * x 2 :=
  inversion_apply x 2

/-- `n(s · x) = s² n(x)`. -/
theorem nsq_smul (s : R) (x : Fin 3 → R) : nsq (s • x) = s ^ 2 * nsq x := by
  simp only [nsq, Pi.smul_apply, smul_eq_mul]; ring

/-- `n(σ x) = n(x)⁻¹`. -/
theorem nsq_inversion {x : Fin 3 → R} (hx : IsUnit (nsq x)) :
    nsq (inversion x) = Ring.inverse (nsq x) := by
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hx
  rw [inversion, nsq_smul]
  linear_combination Ring.inverse (nsq x) * h

/-- **`σ ∘ σ = id`** where `n(x)` is a unit. -/
theorem inversion_inversion {x : Fin 3 → R} (hx : IsUnit (nsq x)) :
    inversion (inversion x) = x := by
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hx
  have hinv : Ring.inverse (Ring.inverse (nsq x)) = nsq x :=
    Ring.inverse_unit (⟨Ring.inverse (nsq x), nsq x, h, by rw [mul_comm]; exact h⟩ : Rˣ)
  rw [inversion, nsq_inversion hx, hinv, inversion, smul_smul, mul_comm, h, one_smul]

/-- The matrix `n⁻¹ I − 2 n⁻² x xᵀ`, the derivative of `σ` at `x`. -/
noncomputable def inversionMatrix (x : Fin 3 → R) : Matrix (Fin 3) (Fin 3) R :=
  fun i j => Ring.inverse (nsq x) * (if i = j then 1 else 0) -
    2 * Ring.inverse (nsq x) ^ 2 * x i * x j

/-- **The Jacobian determinant of the inversion is `−n⁻³`.** -/
theorem det_inversionMatrix {x : Fin 3 → R} (hx : IsUnit (nsq x)) :
    (inversionMatrix x).det = -(Ring.inverse (nsq x)) ^ 3 := by
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hx
  rw [Matrix.det_fin_three]
  simp only [inversionMatrix, Fin.isValue, Fin.reduceEq, if_true, if_false, mul_one, mul_zero]
  generalize Ring.inverse (nsq x) = s at h ⊢
  unfold nsq at h
  linear_combination (-2 * s ^ 3) * h

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- `n(x) > 0` when the height `x₂` is positive. -/
theorem nsq_pos_of_mem {x : Fin 3 → R} (hx : 0 < x 2) : 0 < nsq x := by
  unfold nsq; positivity

/-- **Inversion preserves the upper half-space**: `σ(x)₂ > 0` when `x₂ > 0` and `n(x)` is
a unit. -/
theorem inversion_mem {x : Fin 3 → R} (hx : 0 < x 2) (hu : IsUnit (nsq x)) :
    0 < inversion x 2 := by
  have hn := nsq_pos_of_mem hx
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hu
  have hs : 0 < Ring.inverse (nsq x) := pos_of_mul_pos_left (by rw [h]; exact one_pos) hn.le
  rw [inversion_apply_two]
  exact mul_pos hs hx

end Ordered

end QOU.Core.UnitSphereInversion
