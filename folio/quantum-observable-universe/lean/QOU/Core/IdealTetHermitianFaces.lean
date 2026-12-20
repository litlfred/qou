/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.GeodesicHermitianMobius
import QOU.Core.SignedAreaVerticalPlane

/-!
# QOU.Core.IdealTetHermitianFaces — the four faces of an ideal tetrahedron as Hermitian forms

An ideal tetrahedron with vertices `∞, P₁, P₂, P₃` in upper half-space is cut out by four
open geodesic half-spaces: the three vertical ones over the sides `P_j P_k`, each on the
side of the third vertex, and the exterior of the hemisphere through `P₁, P₂, P₃`. This file
writes each of them as a half-space `F_H > 0` of a Hermitian form `H = (A, β, D)`
(`QOU.Core.GeodesicHermitianForm`), so that the Möbius transformation law applies to it:

* `vertForm b c i`: `A = 0`, and `F(w) = 2 σ · sarea b c (x, y)` with `σ = sarea b c i`, so
  `F > 0` is `verticalHalfSpaceThrough b c i` (`mem_verticalHalfSpaceThrough_iff`);
* `unitHemiForm = (1, 0, −1)`: `F(w) = N(w) − 1`, positive exactly outside the unit
  hemisphere (`eval_unitHemiForm`).

Both have horizontal `β`. Ring-first: a commutative ring, with an order only for the
half-spaces.

-- Ref: [ratcliffe] §4.4, §6.5 (ideal polyhedra; sides as half-spaces)
-- Ref: [thurston1978] Ch. 4
-/

namespace QOU.Core.IdealTetHermitianFaces

open Quaternion QOU.Core.QuaternionPoincare QOU.Core.UnitSphereInversion
open QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.SignedAreaVerticalPlane

variable {R : Type*} [CommRing R]

/-- The vertical face over the line `bc`, oriented towards the reference point `i`. -/
def vertForm (b c i : R × R) : HermForm R where
  A := 0
  β := ⟨sarea b c i * (b.2 - c.2), sarea b c i * (c.1 - b.1), 0, 0⟩
  D := 2 * (sarea b c i * (b.1 * c.2 - b.2 * c.1))

theorem horiz_vertForm_β (b c i : R × R) : Horiz (vertForm b c i).β := ⟨rfl, rfl⟩

theorem eval_vertForm (b c i : R × R) (p : Fin 3 → R) :
    (vertForm b c i).eval (emb p) = 2 * (sarea b c i * sarea b c (p 0, p 1)) := by
  simp only [HermForm.eval, vertForm, emb, sarea_affine, re_mul, re_star, imI_star,
    imJ_star, imK_star]
  ring

/-- The unit hemisphere, oriented towards `∞`: `F(w) = N(w) − 1`. -/
def unitHemiForm : HermForm R where
  A := 1
  β := 0
  D := -1

theorem horiz_unitHemiForm_β : Horiz (unitHemiForm (R := R)).β := ⟨rfl, rfl⟩

theorem eval_unitHemiForm (p : Fin 3 → R) :
    (unitHemiForm (R := R)).eval (emb p) = nsq p - 1 := by
  simp only [HermForm.eval, unitHemiForm, normSq_emb, star_zero, zero_mul, re_zero, mul_zero]
  ring

section Order

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **A vertical face half-space is a Hermitian half-space.** -/
theorem mem_verticalHalfSpaceThrough_iff (b c i : R × R) (p : Fin 3 → R) :
    p ∈ verticalHalfSpaceThrough b c i ↔ 0 < (vertForm b c i).eval (emb p) := by
  rw [eval_vertForm, verticalHalfSpaceThrough, Set.mem_setOf_eq]
  exact (mul_pos_iff_of_pos_left two_pos).symm

/-- The four face forms of the ideal tetrahedron `∞ P₁ P₂ P₃` (vertices on the unit circle):
the unit hemisphere, then the vertical faces opposite `P₁`, `P₂`, `P₃`. -/
def tetForms (P₁ P₂ P₃ : R × R) : Fin 4 → HermForm R :=
  ![unitHemiForm, vertForm P₂ P₃ P₁, vertForm P₁ P₃ P₂, vertForm P₁ P₂ P₃]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem horiz_tetForms_β (P₁ P₂ P₃ : R × R) (k : Fin 4) : Horiz (tetForms P₁ P₂ P₃ k).β := by
  fin_cases k
  · exact horiz_unitHemiForm_β
  · exact horiz_vertForm_β _ _ _
  · exact horiz_vertForm_β _ _ _
  · exact horiz_vertForm_β _ _ _

/-- **The ideal tetrahedron `∞ P₁ P₂ P₃` is the intersection of its four face half-spaces**:
above the floor `N(w) > 1` and on the inner side of each vertical face. -/
theorem halfSpaces_tetForms (P₁ P₂ P₃ : R × R) :
    halfSpaces (tetForms P₁ P₂ P₃) =
      {p | (p ∈ upperHalf ∧ 1 < nsq p) ∧ p ∈ verticalHalfSpaceThrough P₂ P₃ P₁ ∧
        p ∈ verticalHalfSpaceThrough P₁ P₃ P₂ ∧ p ∈ verticalHalfSpaceThrough P₁ P₂ P₃} := by
  ext p
  have h0 : 0 < (unitHemiForm (R := R)).eval (emb p) ↔ 1 < nsq p := by
    rw [eval_unitHemiForm, sub_pos]
  simp only [halfSpaces, Set.mem_setOf_eq, mem_verticalHalfSpaceThrough_iff]
  constructor
  · rintro ⟨hp, h⟩
    exact ⟨⟨hp, h0.mp (h 0)⟩, h 1, h 2, h 3⟩
  · rintro ⟨⟨hp, h⟩, h1, h2, h3⟩
    refine ⟨hp, fun k => ?_⟩
    fin_cases k
    · exact h0.mpr h
    · exact h1
    · exact h2
    · exact h3

end Order

end QOU.Core.IdealTetHermitianFaces
