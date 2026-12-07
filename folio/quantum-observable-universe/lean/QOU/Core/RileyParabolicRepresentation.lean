import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

/-!
# QOU.Core.RileyParabolicRepresentation — Riley's parabolic representations of `4₁` and `5₂`

Riley's parabolic representations of two-bridge knot groups (Riley 1972) send the two
meridian generators to

    X = [[1, 1], [0, 1]],      Y(u) = [[1, 0], [-u, 1]],

and the one relation `W X = Y W` of the two-bridge presentation becomes a polynomial
equation in `u` (the Riley polynomial). This file states the matrices over an arbitrary
commutative ring `R` and proves, for the two knots the corpus computes volumes of:

* **`4₁`** (`W = X⁻¹ Y X Y⁻¹`): the relation holds as soon as `ω² + ω + 1 = 0`
  (`figureEight_relation`). Over `R = ℤ[ω]` the matrices have entries in `ℤ[ω]`, so the
  group they generate lies in `SL(2, ℤ[ω])`: Riley's representation of the figure-eight
  knot group in the Bianchi group `PSL(2, 𝒪₋₃)` (Riley, "A quadratic parabolic group",
  1975).
* **`5₂`** (`W = X Y X⁻¹ Y⁻¹ X Y`): the relation holds as soon as
  `u³ − u² + 2u − 1 = 0` (`fiveTwo_relation`); that cubic has discriminant `−23`, the
  discriminant of the `5₂` shape field.

For `4₁` it also proves the combinatorial input of Poincaré's polyhedron theorem for the
two regular ideal tetrahedra

    T₁ = (∞, −ω, 0, 1),        T₂ = (∞, −1, 0, ω)

(ideal vertices in `ℂ ∪ {∞}`, written as column vectors `(z, 1)` and `(1, 0)`):

* **face pairings** — the four elements `X`, `X Y⁻¹`, `X⁻¹ Y`, `X Y⁻¹ X` send the ideal
  vertices of one face of `T₁ ∪ T₂` to the ideal vertices of another (`facePairing_*`),
  each vertex up to the scalar recorded in the statement (projective equality);
* **edge cycles** — the twelve edges fall into two cycles of six, and the cycle
  transformations are the identity (`edgeCycle₁`, `edgeCycle₂`). With the dihedral angle
  `π/3` of the regular ideal tetrahedron this is the angle sum `6 · π/3 = 2π`.

What is NOT proved here, and is the named hypothesis of
`QOU.Transcendental.MassTheory.KnotComplementVolume`: Poincaré's theorem itself (that
these pairings make `T₁ ∪ T₂` a fundamental domain), the side condition that each
pairing carries the polyhedron to the far side of the target face, and Riley's theorem
that the representation is faithful on the knot group.

No `sorry`, no axiom, no empirical input; ring identities only.

-- Ref: [riley1972] (parabolic representations of two-bridge knot groups)
-- Ref: [thurston1978] Ch. 4 (the figure-eight complement from two regular ideal tetrahedra)
-- Ref: [ratcliffe] §11.2 (Poincaré's polyhedron theorem)
-/

namespace QOU.Core.RileyParabolicRepresentation

open Matrix

variable {R : Type*} [CommRing R]

/-- The meridian `X = [[1, 1], [0, 1]]`. -/
def rileyX : Matrix (Fin 2) (Fin 2) R := !![1, 1; 0, 1]

/-- `X⁻¹ = [[1, -1], [0, 1]]`. -/
def rileyXinv : Matrix (Fin 2) (Fin 2) R := !![1, -1; 0, 1]

/-- The second meridian `Y(u) = [[1, 0], [-u, 1]]`. -/
def rileyY (u : R) : Matrix (Fin 2) (Fin 2) R := !![1, 0; -u, 1]

/-- `Y(u)⁻¹ = [[1, 0], [u, 1]]`. -/
def rileyYinv (u : R) : Matrix (Fin 2) (Fin 2) R := !![1, 0; u, 1]

theorem det_rileyX : (rileyX : Matrix (Fin 2) (Fin 2) R).det = 1 := by
  simp [rileyX, Matrix.det_fin_two]

theorem det_rileyY (u : R) : (rileyY u).det = 1 := by
  simp [rileyY, Matrix.det_fin_two]

theorem rileyX_mul_inv : (rileyX : Matrix (Fin 2) (Fin 2) R) * rileyXinv = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rileyX, rileyXinv, Matrix.mul_apply]

theorem rileyXinv_mul : (rileyXinv : Matrix (Fin 2) (Fin 2) R) * rileyX = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rileyX, rileyXinv, Matrix.mul_apply]

theorem rileyY_mul_inv (u : R) : rileyY u * rileyYinv u = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rileyY, rileyYinv, Matrix.mul_apply]

theorem rileyYinv_mul (u : R) : rileyYinv u * rileyY u = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rileyY, rileyYinv, Matrix.mul_apply]

/-! ## The knot-group relations -/

/-- The `4₁` relator word `W = X⁻¹ Y X Y⁻¹`. -/
def figureEightW (ω : R) : Matrix (Fin 2) (Fin 2) R :=
  rileyXinv * rileyY ω * rileyX * rileyYinv ω

/-- **Riley's `4₁` relation.** If `ω² + ω + 1 = 0` then `W X = Y W`. -/
theorem figureEight_relation {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    figureEightW ω * rileyX = rileyY ω * figureEightW ω := by
  simp only [figureEightW, rileyX, rileyXinv, rileyY, rileyYinv, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp <;>
    first
    | ring1
    | linear_combination hω
    | linear_combination (-1 : R) * hω
    | linear_combination ω * hω

/-- The `5₂` relator word `W = X Y X⁻¹ Y⁻¹ X Y`. -/
def fiveTwoW (u : R) : Matrix (Fin 2) (Fin 2) R :=
  rileyX * rileyY u * rileyXinv * rileyYinv u * rileyX * rileyY u

/-- **Riley's `5₂` relation.** If `u³ − u² + 2u − 1 = 0` then `W X = Y W`. -/
theorem fiveTwo_relation {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    fiveTwoW u * rileyX = rileyY u * fiveTwoW u := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fiveTwoW, rileyX, rileyXinv, rileyY, rileyYinv, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination hu
    | linear_combination (-1 : R) * hu
    | linear_combination u * hu
    | linear_combination (-u) * hu

/-! ## `4₁`: face pairings of `T₁ ∪ T₂` on ideal vertices -/

/-- The ideal point `z ∈ ℂ`, as the column vector `(z, 1)`. -/
def pt (z : R) : Fin 2 → R := ![z, 1]

/-- The ideal point `∞`, as the column vector `(1, 0)`. -/
def ptInf : Fin 2 → R := ![1, 0]

section FacePairings

variable {ω : R} (hω : ω ^ 2 + ω + 1 = 0)
include hω

omit hω in
/-- **Pairing 1** (`X`): face `(∞, −1, 0)` of `T₂` → face `(∞, 0, 1)` of `T₁`. -/
theorem facePairing_X :
    rileyX *ᵥ (ptInf : Fin 2 → R) = ptInf ∧
    rileyX *ᵥ pt (-1 : R) = pt 0 ∧
    rileyX *ᵥ pt (0 : R) = pt 1 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [rileyX, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- **Pairing 2** (`X Y⁻¹`): face `(∞, 0, ω)` of `T₂` → face `(−ω, 1, 0)` of `T₁`. -/
theorem facePairing_XYinv :
    (rileyX * rileyYinv ω) *ᵥ ptInf = ω • pt (-ω) ∧
    (rileyX * rileyYinv ω) *ᵥ pt 0 = pt 1 ∧
    (rileyX * rileyYinv ω) *ᵥ pt ω = (-ω) • pt 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [rileyX, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      Matrix.mul_apply] <;>
    first
    | ring1
    | linear_combination hω
    | linear_combination (-1 : R) * hω

/-- **Pairing 3** (`X⁻¹ Y`): face `(∞, −ω, 0)` of `T₁` → face `(ω, 0, −1)` of `T₂`. -/
theorem facePairing_XinvY :
    (rileyXinv * rileyY ω) *ᵥ ptInf = (-ω) • pt ω ∧
    (rileyXinv * rileyY ω) *ᵥ pt (-ω) = (-ω) • pt 0 ∧
    (rileyXinv * rileyY ω) *ᵥ pt 0 = pt (-1) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [rileyXinv, rileyY, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      Matrix.mul_apply] <;>
    first
    | ring1
    | linear_combination hω
    | linear_combination (-1 : R) * hω

/-- **Pairing 4** (`X Y⁻¹ X`): face `(∞, −1, ω)` of `T₂` → face `(−ω, 1, ∞)` of `T₁`. -/
theorem facePairing_XYinvX :
    (rileyX * rileyYinv ω * rileyX) *ᵥ ptInf = ω • pt (-ω) ∧
    (rileyX * rileyYinv ω * rileyX) *ᵥ pt (-1) = pt 1 ∧
    (rileyX * rileyYinv ω * rileyX) *ᵥ pt ω = (1 + ω) • ptInf := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [rileyX, rileyYinv, pt, ptInf, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      Matrix.mul_apply] <;>
    first
    | ring1
    | linear_combination hω
    | linear_combination (-1 : R) * hω

/-! ## `4₁`: the two edge cycles -/

/-- **Edge cycle 1** (the class of the edge `(∞, −ω)` of `T₁`): pairings
`X⁻¹Y, XY⁻¹, X⁻¹, Y⁻¹X... ` in the order met, composing to the identity. Written as the
product `(XY⁻¹X)(YX⁻¹)(Y⁻¹X)X⁻¹(XY⁻¹)(X⁻¹Y) = 1`. -/
theorem edgeCycle₁ :
    (rileyX * rileyYinv ω * rileyX) * (rileyY ω * rileyXinv) * (rileyYinv ω * rileyX) *
      rileyXinv * (rileyX * rileyYinv ω) * (rileyXinv * rileyY ω) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rileyX, rileyXinv, rileyY, rileyYinv, Matrix.mul_fin_two] <;>
    first
    | ring1
    | linear_combination (ω ^ 3 + 2 * ω ^ 2 + ω) * hω
    | linear_combination (-(ω ^ 3 + 2 * ω ^ 2 + ω)) * hω
    | linear_combination (-ω ^ 2 - ω + 1) * hω
    | linear_combination (ω ^ 2 + ω - 1) * hω
    | linear_combination (ω ^ 3 + ω ^ 2 + ω) * hω
    | linear_combination (-(ω ^ 3 + ω ^ 2 + ω)) * hω
    | linear_combination (-ω ^ 2) * hω
    | linear_combination (ω ^ 2) * hω

omit hω in
/-- **Edge cycle 2** (the class of the edge `(∞, 0)` of `T₁`):
`X (X⁻¹YX⁻¹)(XY⁻¹)X⁻¹(XY⁻¹X)(X⁻¹Y) = 1`. -/
theorem edgeCycle₂ :
    rileyX * (rileyXinv * rileyY ω * rileyXinv) * (rileyX * rileyYinv ω) * rileyXinv *
      (rileyX * rileyYinv ω * rileyX) * (rileyXinv * rileyY ω) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rileyX, rileyXinv, rileyY, rileyYinv, Matrix.mul_fin_two] <;>
    ring1

end FacePairings

end QOU.Core.RileyParabolicRepresentation
