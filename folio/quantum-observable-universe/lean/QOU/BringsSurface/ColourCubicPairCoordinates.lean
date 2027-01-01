import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Fin

/-!
# The three colour coordinates are the roots of a cubic in the two pair coordinates

Bring's curve is the zero set of `Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0` in five homogeneous coordinates.
Split them as the two **pair coordinates** `x₀, x₁` and the three **colour coordinates**
`x₂, x₃, x₄`. Given the pair coordinates, the three equations fix the first three power sums of
the colours:

  `x₂ + x₃ + x₄ = −(x₀ + x₁)`, `x₂² + x₃² + x₄² = −(x₀² + x₁²)`, `x₂³ + x₃³ + x₄³ = −(x₀³ + x₁³)`.

Newton's identities then fix the monic cubic with roots `x₂, x₃, x₄`. To stay inside a commutative
ring (no division by 2 or 3) everything is multiplied by `6`.

## Results (no `sorry`)

* `six_mul_colour_product`: on Bring's cone, `6 · ∏ (X − c i) = colourCubic x₀ x₁ X`, where the
  right side depends on the pair coordinates only.
* `colourCubic_root`: each colour coordinate is a root of `colourCubic x₀ x₁`.
* `colour_product_perm`: the product is invariant under every permutation of the three colours,
  so the cubic does not see their order.
* `colourCubic_vertex`: at `x₀ = x₁ = 0` the cubic is `6 X³`; `six_mul_cube_eq_zero_of_pair_zero`:
  there every colour coordinate `c` has `6 c³ = 0` (over a reduced ring with `6` not a zero divisor
  this forces `c = 0`, so only the vertex of the cone lies over the origin of the pair plane).
* `colourCubic_homogeneous`: `colourCubic (t x₀) (t x₁) (t X) = t³ · colourCubic x₀ x₁ X`, so the
  projection to the pair plane commutes with the common scaling of all five coordinates.

What is not here: that the projection `(xᵢ) ↦ (x₀, x₁)` of the cone is the quotient by the
permutations of the colours (that needs normality of the cone and the Galois group of the cubic,
`QOU.BringsSurface.ColourTubeGalois.galois_full` for an affine form of it), and anything about the
links of the two singularities.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ColourCubicPairCoordinates

open BigOperators

variable {R : Type*} [CommRing R]

/-- First power sum of the colours, read off the pair coordinates. -/
def colourP1 (x₀ x₁ : R) : R := -(x₀ + x₁)

/-- Second power sum of the colours, read off the pair coordinates. -/
def colourP2 (x₀ x₁ : R) : R := -(x₀ ^ 2 + x₁ ^ 2)

/-- Third power sum of the colours, read off the pair coordinates. -/
def colourP3 (x₀ x₁ : R) : R := -(x₀ ^ 3 + x₁ ^ 3)

/-- Six times the monic cubic whose roots are the colour coordinates, written in the pair
coordinates only (Newton's identities, multiplied through by `6`). -/
def colourCubic (x₀ x₁ X : R) : R :=
  6 * X ^ 3 - 6 * colourP1 x₀ x₁ * X ^ 2
    + 3 * (colourP1 x₀ x₁ ^ 2 - colourP2 x₀ x₁) * X
    - (colourP1 x₀ x₁ ^ 3 - 3 * colourP1 x₀ x₁ * colourP2 x₀ x₁ + 2 * colourP3 x₀ x₁)

/-- Newton's identity for three variables, multiplied by `6`, valid in any commutative ring. -/
theorem six_mul_prod_newton (a b c X : R) :
    6 * ((X - a) * (X - b) * (X - c)) =
      6 * X ^ 3 - 6 * (a + b + c) * X ^ 2
        + 3 * ((a + b + c) ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)) * X
        - ((a + b + c) ^ 3 - 3 * (a + b + c) * (a ^ 2 + b ^ 2 + c ^ 2)
            + 2 * (a ^ 3 + b ^ 3 + c ^ 3)) := by
  ring

/-- On Bring's cone the product of `X` minus the colour coordinates, times `6`, depends on the
pair coordinates only. -/
theorem six_mul_colour_product (x₀ x₁ x₂ x₃ x₄ X : R)
    (h₁ : x₀ + x₁ + x₂ + x₃ + x₄ = 0)
    (h₂ : x₀ ^ 2 + x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 = 0)
    (h₃ : x₀ ^ 3 + x₁ ^ 3 + x₂ ^ 3 + x₃ ^ 3 + x₄ ^ 3 = 0) :
    6 * ((X - x₂) * (X - x₃) * (X - x₄)) = colourCubic x₀ x₁ X := by
  have hs : x₂ + x₃ + x₄ = colourP1 x₀ x₁ := by
    unfold colourP1; linear_combination h₁
  have hp : x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 = colourP2 x₀ x₁ := by
    unfold colourP2; linear_combination h₂
  have hc : x₂ ^ 3 + x₃ ^ 3 + x₄ ^ 3 = colourP3 x₀ x₁ := by
    unfold colourP3; linear_combination h₃
  rw [six_mul_prod_newton, hs, hp, hc]
  rfl

/-- Each colour coordinate is a root of the cubic in the pair coordinates (the first; the other
two follow by `colour_product_perm`). -/
theorem colourCubic_root (x₀ x₁ x₂ x₃ x₄ : R)
    (h₁ : x₀ + x₁ + x₂ + x₃ + x₄ = 0)
    (h₂ : x₀ ^ 2 + x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 = 0)
    (h₃ : x₀ ^ 3 + x₁ ^ 3 + x₂ ^ 3 + x₃ ^ 3 + x₄ ^ 3 = 0) :
    colourCubic x₀ x₁ x₂ = 0 := by
  rw [← six_mul_colour_product x₀ x₁ x₂ x₃ x₄ x₂ h₁ h₂ h₃]
  ring

/-- The colour product is invariant under every permutation of the three colours. -/
theorem colour_product_perm (c : Fin 3 → R) (σ : Equiv.Perm (Fin 3)) (X : R) :
    ∏ i, (X - c (σ i)) = ∏ i, (X - c i) :=
  Equiv.prod_comp σ (fun i => X - c i)

/-- The `Fin 3` form of `six_mul_colour_product`. -/
theorem six_mul_colour_product_fin (x₀ x₁ : R) (c : Fin 3 → R) (X : R)
    (h₁ : x₀ + x₁ + ∑ i, c i = 0)
    (h₂ : x₀ ^ 2 + x₁ ^ 2 + ∑ i, c i ^ 2 = 0)
    (h₃ : x₀ ^ 3 + x₁ ^ 3 + ∑ i, c i ^ 3 = 0) :
    6 * ∏ i, (X - c i) = colourCubic x₀ x₁ X := by
  simp only [Fin.sum_univ_three, Fin.prod_univ_three] at *
  exact six_mul_colour_product x₀ x₁ (c 0) (c 1) (c 2) X
    (by linear_combination h₁) (by linear_combination h₂) (by linear_combination h₃)

/-- At the vertex of the pair plane the cubic is `6 X³`. -/
theorem colourCubic_vertex (X : R) : colourCubic (0 : R) 0 X = 6 * X ^ 3 := by
  simp [colourCubic, colourP1, colourP2, colourP3]

/-- Over the origin of the pair plane every colour coordinate satisfies `6 c³ = 0`. -/
theorem six_mul_cube_eq_zero_of_pair_zero (x₂ x₃ x₄ : R)
    (h₁ : (0 : R) + 0 + x₂ + x₃ + x₄ = 0)
    (h₂ : (0 : R) ^ 2 + 0 ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 = 0)
    (h₃ : (0 : R) ^ 3 + 0 ^ 3 + x₂ ^ 3 + x₃ ^ 3 + x₄ ^ 3 = 0) :
    6 * x₂ ^ 3 = 0 := by
  rw [← colourCubic_vertex]
  exact colourCubic_root 0 0 x₂ x₃ x₄ h₁ h₂ h₃

/-- The cubic is homogeneous of degree three in `(x₀, x₁, X)`: the projection to the pair plane
commutes with the common scaling of all five coordinates. -/
theorem colourCubic_homogeneous (t x₀ x₁ X : R) :
    colourCubic (t * x₀) (t * x₁) (t * X) = t ^ 3 * colourCubic x₀ x₁ X := by
  simp only [colourCubic, colourP1, colourP2, colourP3]
  ring

end QOU.BringsSurface.ColourCubicPairCoordinates
