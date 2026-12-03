import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-!
# The colour cubic is projectively equivalent to Cremona 50a1

Bean `qou-35z9`; audit `docs/audits/2026-12-03-nine-gap-external-review.md`.

The colour cubic of `brings-surface/color-elliptic` is the plane cubic
`h₃(X, z, w) = 0`, where `h₃` is the complete homogeneous symmetric polynomial of degree 3 in
three variables. Cremona's curve 50a1 is `y² + xy + y = x³ − x − 2`, whose projective closure is
`Y²Z + XYZ + YZ² = X³ − XZ² − 2Z³`.

The integer matrix
```
M = [[-1, -1, -3], [-3, 2, 1], [2, 2, 1]]      (det M = 25)
```
carries one cubic form to the other up to the scalar 25, and `M' = 5 M⁻¹` (an integer matrix)
goes back up to the scalar 5. Since `M M' = 5 · I`, over any commutative ring in which `5` is a unit
the projective linear map `[p] ↦ [M p]` is an isomorphism of the two plane cubics. In particular
they are isomorphic over `ℚ` (and over `ℤ[1/5]`), so `j(E_col) = j(50a1) = −25/2`.

Everything is a polynomial identity over a generic commutative ring; no `ℝ`.
-/

namespace QOU.BringsSurface.ColourCubicIso50a1

variable {R : Type*} [CommRing R]

/-- The colour cubic `h₃(X, z, w)`, the complete homogeneous symmetric polynomial of degree 3. -/
def colourCubic (X z w : R) : R :=
  X ^ 3 + (z + w) * X ^ 2 + (z ^ 2 + z * w + w ^ 2) * X + (z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3)

/-- The projective Weierstrass form of Cremona 50a1, `[a₁,a₂,a₃,a₄,a₆] = [1,0,1,−1,−2]`,
written as `Y²Z + a₁XYZ + a₃YZ² − (X³ + a₂X²Z + a₄XZ² + a₆Z³)`. -/
def cubic50a1 (X Y Z : R) : R :=
  Y ^ 2 * Z + X * Y * Z + Y * Z ^ 2 - (X ^ 3 - X * Z ^ 2 - 2 * Z ^ 3)

/-- The forward linear map `M`. -/
def fwd (X z w : R) : R × R × R :=
  (-(X + z + 3 * w), -3 * X + 2 * z + w, 2 * X + 2 * z + w)

/-- The backward linear map `M' = 5 M⁻¹`. -/
def bwd (A B C : R) : R × R × R :=
  (-B + C, A + B + 2 * C, -2 * A - C)

/-- `50a1 ∘ M = 25 · h₃`. -/
theorem cubic50a1_fwd (X z w : R) :
    cubic50a1 (fwd X z w).1 (fwd X z w).2.1 (fwd X z w).2.2 = 25 * colourCubic X z w := by
  simp only [cubic50a1, fwd, colourCubic]; ring

/-- `h₃ ∘ M' = 5 · 50a1`. -/
theorem colourCubic_bwd (A B C : R) :
    colourCubic (bwd A B C).1 (bwd A B C).2.1 (bwd A B C).2.2 = 5 * cubic50a1 A B C := by
  simp only [colourCubic, bwd, cubic50a1]; ring

/-- `M' ∘ M = 5 · id`. -/
theorem bwd_fwd (X z w : R) :
    bwd (fwd X z w).1 (fwd X z w).2.1 (fwd X z w).2.2 = (5 * X, 5 * z, 5 * w) := by
  simp only [bwd, fwd, Prod.mk.injEq]; refine ⟨by ring, by ring, by ring⟩

/-- `M ∘ M' = 5 · id`. -/
theorem fwd_bwd (A B C : R) :
    fwd (bwd A B C).1 (bwd A B C).2.1 (bwd A B C).2.2 = (5 * A, 5 * B, 5 * C) := by
  simp only [bwd, fwd, Prod.mk.injEq]; refine ⟨by ring, by ring, by ring⟩

/-- When `5` is a unit, `M` maps the zero set of `h₃` onto the zero set of 50a1, and `M'` maps
it back; together with `fwd_bwd` / `bwd_fwd` this is a projective isomorphism. -/
theorem zero_iff (h5 : IsUnit (5 : R)) (X z w : R) :
    colourCubic X z w = 0 ↔ cubic50a1 (fwd X z w).1 (fwd X z w).2.1 (fwd X z w).2.2 = 0 := by
  rw [cubic50a1_fwd]
  have h25 : IsUnit (25 : R) := by
    have : (25 : R) = 5 * 5 := by norm_num
    rw [this]; exact h5.mul h5
  constructor
  · intro h; rw [h, mul_zero]
  · intro h; exact (h25.mul_right_eq_zero).1 h

/-- The point `[−1 : 1 : 0]` lies on the colour cubic and is sent to the point at infinity
`[0 : 1 : 0]` of 50a1 (up to the scalar `−5`). -/
theorem flex_to_infinity :
    colourCubic (-1 : R) 1 0 = 0 ∧ fwd (-1 : R) 1 0 = (0, 5, 0) := by
  refine ⟨by simp only [colourCubic]; ring, ?_⟩
  simp only [fwd, Prod.mk.injEq]; refine ⟨by ring, by ring, by ring⟩

end QOU.BringsSurface.ColourCubicIso50a1
