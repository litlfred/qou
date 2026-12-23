/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkMap
import BraidKnotOctonion.Topology.PL.RegularProjection
import Mathlib.Data.Matrix.Mul

/-!
# Shears that make a direction vertical

Over an ordered commutative ring `𝕜`, for a direction `v : 𝕜³` and `θ : 𝕜`, the shear

`shear v θ x = (c x₀ - θ x₂ v₀, c x₁ - θ x₂ v₁, x₂)`, `c = 1 - θ + θ v₂`,

is the identity at `θ = 0` (`shear_zero`) and is injective when `c ≠ 0` (`shear_injective`). At
`θ = 1` it projects to the plane by `x ↦ v₂ (x₀, x₁) - x₂ (v₀, v₁)`, so two points have the same
vertical projection after the shear exactly when the segment between them is parallel to `v`
(`pr_shear_one_eq_iff`). Projecting the sheared link vertically is projecting the link along `v`.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The shear `x ↦ (c x₀ - θ x₂ v₀, c x₁ - θ x₂ v₁, x₂)` with `c = 1 - θ + θ v₂`. -/
def shear (v : Fin 3 → 𝕜) (θ : 𝕜) : (Fin 3 → 𝕜) →ₗ[𝕜] (Fin 3 → 𝕜) :=
  Matrix.mulVecLin !![1 - θ + θ * v 2, 0, -(θ * v 0); 0, 1 - θ + θ * v 2, -(θ * v 1); 0, 0, 1]

variable (v : Fin 3 → 𝕜) (θ : 𝕜) (x : Fin 3 → 𝕜)

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma shear_apply_zero : shear v θ x 0 = (1 - θ + θ * v 2) * x 0 - θ * x 2 * v 0 := by
  simp [shear, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma shear_apply_one : shear v θ x 1 = (1 - θ + θ * v 2) * x 1 - θ * x 2 * v 1 := by
  simp [shear, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma shear_apply_two : shear v θ x 2 = x 2 := by
  simp [shear, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- The shear at `θ = 0` is the identity. -/
lemma shear_zero : shear v 0 = LinearMap.id := by
  ext x i
  fin_cases i
  · simp [shear_apply_zero]
  · simp [shear_apply_one]
  · simp [shear_apply_two]

/-- **The shear is injective when `1 - θ + θ v₂ ≠ 0`.** -/
theorem shear_injective {v : Fin 3 → 𝕜} {θ : 𝕜} (hc : 1 - θ + θ * v 2 ≠ 0) :
    Function.Injective (shear v θ) := by
  intro x y h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  rw [shear_apply_zero, shear_apply_zero] at h0
  rw [shear_apply_one, shear_apply_one] at h1
  rw [shear_apply_two, shear_apply_two] at h2
  rw [h2] at h0 h1
  ext i
  fin_cases i
  · exact mul_left_cancel₀ hc (by simpa using h0)
  · exact mul_left_cancel₀ hc (by simpa using h1)
  · exact h2

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- **After the shear at `θ = 1`, two points project to the same point of the plane exactly when
the segment between them is parallel to `v`.** -/
theorem pr_shear_one_eq_iff (y : Fin 3 → 𝕜) :
    pr (shear v 1 x) = pr (shear v 1 y) ↔
      v 2 * (x 0 - y 0) = (x 2 - y 2) * v 0 ∧ v 2 * (x 1 - y 1) = (x 2 - y 2) * v 1 := by
  change (shear v 1 x 0, shear v 1 x 1) = (shear v 1 y 0, shear v 1 y 1) ↔ _
  simp only [Prod.mk.injEq, shear_apply_zero, shear_apply_one]
  constructor
  · rintro ⟨h0, h1⟩
    exact ⟨by linear_combination h0, by linear_combination h1⟩
  · rintro ⟨h0, h1⟩
    exact ⟨by linear_combination h0, by linear_combination h1⟩

/-- The image of a polygon under the identity is the polygon. -/
lemma Polygon.map_id (P : Polygon 𝕜 (Fin 3 → 𝕜)) : P.map LinearMap.id = P := by
  cases P; rfl

/-- The image of a link under the identity is the link. -/
lemma PolygonalLink.map_id (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) :
    L.map LinearMap.id Function.injective_id = L := by
  cases L with
  | mk k comp simple disjoint =>
    simp only [PolygonalLink.map, Polygon.map_id]

end QOU.MathlibExt.PL
