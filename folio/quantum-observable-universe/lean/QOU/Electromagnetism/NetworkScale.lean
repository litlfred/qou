import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Regular
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# No law of a network fixes the scale of its conductances

Ref: [leitner2026] `def:electrical-network`, `prop:kron-reduction`, `prop:kennelly-stellar-exact`,
`prop:facet-stellar-area-split`, `prop:suq2-kirchhoff-gyrator-right-hand-rule`.

Everything is over a commutative ring. `t` is a unit by which all conductances are multiplied.

* `laplacian_scale`, `potential_scale`: Kirchhoff's law holds for `c` with the potential `φ` exactly when it
  holds for `t c` with the potential `t⁻¹ φ`. So all resistances are divided by `t`.
* `elimination_scale`: eliminating inner vertices (the Schur complement) commutes with the scale.
* `regluing_scale`: two networks with the same reduction still have the same reduction after both are
  multiplied by `t`. So a rule of re-gluing that holds for one scale holds for every scale.
* `star_leg_scale`: the legs of Kennelly's star scale like the sides of the triangle.
* `triangle_relation_scale`: the relation `x y + y z + z x = 1` survives the scale only if `t ^ 2 = 1`.
* `triangle_relation_constant`: for the weights `k x, k y, k z` the same expression is `k ^ 2`. So the relation
  with the value `1` says that the constant was set to `1`; it does not derive it.
* `no_gyrator_of_one_state`: a pairing on one state has no antisymmetric part.

Not claimed: anything about sums over integer fluxes, which are not homogeneous in the conductance.
-/

namespace QOU.Electromagnetism.NetworkScale

open Matrix

variable {R : Type*} [CommRing R]

section Kirchhoff

variable {V : Type*} [Fintype V]

/-- The Laplacian of the conductances `c`. -/
def laplacian (c : V → V → R) (φ : V → R) (x : V) : R := ∑ y, c x y * (φ x - φ y)

theorem laplacian_scale (c : V → V → R) (φ : V → R) (t : R) (x : V) :
    laplacian (fun a b => t * c a b) φ x = t * laplacian c φ x := by
  simp only [laplacian, Finset.mul_sum, mul_assoc]

/-- The same currents are driven through `t c` by the potential divided by `t`. -/
theorem potential_scale (c : V → V → R) (φ J : V → R) (t : Rˣ) :
    (∀ x, laplacian c φ x = J x) ↔
      ∀ x, laplacian (fun a b => (t : R) * c a b) (fun a => ((t⁻¹ : Rˣ) : R) * φ a) x = J x := by
  have h : ∀ x, laplacian (fun a b => (t : R) * c a b) (fun a => ((t⁻¹ : Rˣ) : R) * φ a) x
      = laplacian c φ x := by
    intro x
    refine Finset.sum_congr rfl fun y _ => ?_
    linear_combination c x y * (φ x - φ y) * t.mul_inv
  simp only [h]

end Kirchhoff

section Elimination

variable {S U U' : Type*} [Fintype U] [Fintype U']

/-- Elimination of the vertices `U`, with a left inverse `P` of their block. -/
def reduce (A : Matrix S S R) (B : Matrix S U R) (P : Matrix U U R) (C : Matrix U S R) : Matrix S S R :=
  A - B * P * C

/-- `t⁻¹ P` is a left inverse of the scaled block. -/
theorem left_inverse_scale [DecidableEq U] {P D : Matrix U U R} (h : P * D = 1) (t : Rˣ) :
    (((t⁻¹ : Rˣ) : R) • P) * ((t : R) • D) = 1 := by
  rw [smul_mul_smul_comm, h, t.inv_mul, one_smul]

theorem elimination_scale (A : Matrix S S R) (B : Matrix S U R) (P : Matrix U U R) (C : Matrix U S R)
    (t : Rˣ) :
    reduce ((t : R) • A) ((t : R) • B) (((t⁻¹ : Rˣ) : R) • P) ((t : R) • C)
      = (t : R) • reduce A B P C := by
  simp only [reduce, Matrix.smul_mul, Matrix.mul_smul, smul_smul, smul_sub, t.inv_mul, mul_one]

/-- **Re-gluing does not see the scale.** -/
theorem regluing_scale (A : Matrix S S R) (B : Matrix S U R) (P : Matrix U U R) (C : Matrix U S R)
    (A' : Matrix S S R) (B' : Matrix S U' R) (P' : Matrix U' U' R) (C' : Matrix U' S R) (t : Rˣ) :
    reduce A B P C = reduce A' B' P' C' ↔
      reduce ((t : R) • A) ((t : R) • B) (((t⁻¹ : Rˣ) : R) • P) ((t : R) • C)
        = reduce ((t : R) • A') ((t : R) • B') (((t⁻¹ : Rˣ) : R) • P') ((t : R) • C') := by
  rw [elimination_scale, elimination_scale]
  refine ⟨fun h => by rw [h], fun h => ?_⟩
  have := congrArg (fun M => ((t⁻¹ : Rˣ) : R) • M) h
  simpa only [smul_smul, t.inv_mul, one_smul] using this

end Elimination

/-- The leg `s / y` of the star, with `s = x y + y z + z x`. -/
theorem star_leg_scale (x z : R) (y t : Rˣ) :
    ((t : R) * x * (t * y) + t * y * (t * z) + t * z * (t * x)) * (((t * y)⁻¹ : Rˣ) : R)
      = t * ((x * y + y * z + z * x) * ((y⁻¹ : Rˣ) : R)) := by
  rw [mul_inv, Units.val_mul]
  linear_combination (t : R) * (x * y + y * z + z * x) * ((y⁻¹ : Rˣ) : R) * t.mul_inv

theorem triangle_relation_constant {x y z : R} (h : x * y + y * z + z * x = 1) (k : R) :
    (k * x) * (k * y) + (k * y) * (k * z) + (k * z) * (k * x) = k ^ 2 := by
  linear_combination k ^ 2 * h

theorem triangle_relation_scale {x y z : R} (h : x * y + y * z + z * x = 1) (t : R) :
    (t * x) * (t * y) + (t * y) * (t * z) + (t * z) * (t * x) = 1 ↔ t ^ 2 = 1 := by
  rw [triangle_relation_constant h]

/-- **One state has no gyrator.** -/
theorem no_gyrator_of_one_state {ι : Type*} [Subsingleton ι] (E : Matrix ι ι R) : E - Eᵀ = 0 := by
  ext i j
  rw [Subsingleton.elim i j]
  simp

end QOU.Electromagnetism.NetworkScale
