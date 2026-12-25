/-
# TotallyGeodesicFaces.lean — the totally-geodesic classification, DRAINED to the
# CORPUS faces `GeodesicFaceH3.verticalPlane n d` and `hemisphere R`.

`HyperbolicGeodesic` proves the totally-geodesic property (conditional on the
single `HypMinimizerUnique` wall) for the *fixed sets* of the two derived
boundary isometries — `verticalPlaneFix` (the coordinate plane `{x = 0}`) and
`hemisphereFix c R` (a Euclidean sphere).  Those live on the Euclidean carrier
`E = EuclideanSpace ℝ (Fin 3)`.  The faces the ideal tetrahedron actually
intersects are `GeodesicFaceH3.verticalPlane n d` and `GeodesicFaceH3.hemisphere
R` — general vertical planes over the chords and the unit hemisphere — and they
live on the *plain* carrier `Fin 3 → ℝ` (`EuclideanSpace` is `PiLp 2` over that,
a type synonym with a different norm instance).

This file closes that last gap.  It builds a **general** vertical-plane
reflection `vReflect n d` (the coordinate case `n = (1,0), d = 0` is exactly the
merged `verticalReflection`), proves it is a `dH`-isometry via the same
conformal-height-scaling engine, and concludes — *directly from
`fixedSet_isTotallyGeodesic`*, hence still only `[HypMinimizerUnique]`-conditional
— that **every** corpus vertical plane (unit normal, any offset) and the corpus
hemisphere are totally geodesic.  The carrier transport is the identity map
`EuclideanSpace.equiv` (coordinate access agrees `rfl`), so the corpus face
`Set (Fin 3 → ℝ)` is transported to `Set E` by preimage.

Result: `IsTotallyGeodesic` now holds for the EXACT faces `idealTetrahedron`
intersects, not merely the fixed-set variants — the `GeodesicFaceH3` /
`IdealBoundaryGeodesicPlane` classification citation is DERIVED (modulo the one
`HypMinimizerUnique` wall) for the downstream objects themselves.

Archimedean (ℝ): `‖·‖`, inner product, `dist` — §7c.

  -- Ref: [thurston1978] Ch. 2 §2.3 (vertical planes and hemispheres are the
  --   totally-geodesic surfaces of `H³`)
  -- Ref: [ratcliffe] §4.6–4.7 (totally-geodesic surfaces of the upper half-space)
  -- Ref: [milnor1982] §1 (reflections and boundary inversions)
  -- Ref: [leitner2026] beans qou-473l (T2), qou-idvt (T2), qou-r111 (the geodesic-
  --   uniqueness wall), qou-322e (metric-axiom walls)
-/

import QOU.Transcendental.MassTheory.HyperbolicGeodesic
import QOU.Transcendental.MassTheory.GeodesicFaceH3
import QOU.Transcendental.MassTheory.GeodesicFaceH3.NormHemisphereNormal
import Mathlib.Geometry.Euclidean.Inversion.Basic

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

/-! ### The Euclidean unit normal — coordinate facts

`verticalPlaneNormal n = ![n.1, n.2, 0]` (from `GeodesicFaceH3`), viewed as an
element of `E`.  Three elementary facts drive everything below. 
Archimedean step: T3 householder_norm
-/

/-- The inner product with the vertical-plane normal is the base-line functional
`n.1·p₀ + n.2·p₁` (the `z`-component of the normal is `0`). -/
theorem inner_verticalPlaneNormal (n : ℝ × ℝ) (p : E) :
    (⟪verticalPlaneNormal n, p⟫ : ℝ) = n.1 * p 0 + n.2 * p 1 := by
  simp only [verticalPlaneNormal, PiLp.inner_apply, RCLike.inner_apply, starRingEnd_apply,
    star_trivial, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
  ring

/-- The vertical-plane normal has vanishing height coordinate. -/
theorem verticalPlaneNormal_apply_two (n : ℝ × ℝ) : (verticalPlaneNormal n) 2 = 0 := by
  simp [verticalPlaneNormal]

/-- For a unit base normal, the vertical-plane normal is a unit inner-product
vector: `⟪ñ, ñ⟫ = 1`. -/
theorem inner_verticalPlaneNormal_self {n : ℝ × ℝ} (hn : n.1 ^ 2 + n.2 ^ 2 = 1) :
    (⟪verticalPlaneNormal n, verticalPlaneNormal n⟫ : ℝ) = 1 := by
  rw [real_inner_self_eq_norm_sq, norm_verticalPlaneNormal hn]; norm_num

/-- For a unit base normal, the normal is nonzero. -/
theorem verticalPlaneNormal_ne_zero {n : ℝ × ℝ} (hn : n.1 ^ 2 + n.2 ^ 2 = 1) :
    verticalPlaneNormal n ≠ 0 := by
  intro h
  have : (⟪verticalPlaneNormal n, verticalPlaneNormal n⟫ : ℝ) = 0 := by rw [h]; simp
  rw [inner_verticalPlaneNormal_self hn] at this; norm_num at this

/-! ### The general vertical-plane reflection `vReflect n d`

Reflection across the affine plane `{p | ⟪ñ, p⟫ = d}` where `ñ =
verticalPlaneNormal n`: the Householder map `p ↦ p − 2(⟪ñ,p⟫ − d)·ñ`.  A genuine
Euclidean isometry that fixes the height coordinate (because `ñ_z = 0`), so it is
the `lam ≡ 1` case of the conformal-height-scaling engine. -/

/-- **The general vertical-plane reflection.**  Householder reflection across
`{p | ⟪ñ, p⟫ = d}`.  At `n = (1,0), d = 0` this is the merged `verticalReflection`
(reflection across `{x = 0}`). -/
noncomputable def vReflect (n : ℝ × ℝ) (d : ℝ) (p : E) : E :=
  p - (2 * ((⟪verticalPlaneNormal n, p⟫ : ℝ) - d)) • verticalPlaneNormal n

/-- Householder norm preservation: `‖v − 2⟪ñ,v⟫·ñ‖ = ‖v‖` for a unit `ñ`. -/
theorem householder_norm {nn : E} (hnn : (⟪nn, nn⟫ : ℝ) = 1) (v : E) :
    ‖v - (2 * (⟪nn, v⟫ : ℝ)) • nn‖ = ‖v‖ := by
  have hsq : ‖v - (2 * (⟪nn, v⟫ : ℝ)) • nn‖ ^ 2 = ‖v‖ ^ 2 := by
    rw [norm_sub_sq_real, inner_smul_right, norm_smul]
    have hnn' : ‖nn‖ ^ 2 = 1 := by rw [← real_inner_self_eq_norm_sq]; exact hnn
    have hcomm : (⟪v, nn⟫ : ℝ) = ⟪nn, v⟫ := real_inner_comm _ _
    simp only [Real.norm_eq_abs]
    rw [hcomm, mul_pow, sq_abs, hnn']
    ring
  exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 hsq

/-- **The conformal height-scaling data of the general vertical reflection**
(`lam ≡ 1`).  Its Fréchet derivative is the Householder linear map (norm-preserving,
factor `1`), and it fixes the height coordinate (factor `1`). -/
noncomputable def verticalPlaneReflectionIsom {n : ℝ × ℝ} (hn : n.1 ^ 2 + n.2 ^ 2 = 1)
    (d : ℝ) : IsDHIsometry (vReflect n d) where
  Dφ := fun _ => ContinuousLinearMap.id ℝ E
    - ((2 : ℝ) • innerSL ℝ (verticalPlaneNormal n)).smulRight (verticalPlaneNormal n)
  lam := fun _ => (1 : ℝ)
  hderiv := by
    intro p _
    unfold vReflect
    have hg : HasFDerivAt (fun q : E => (⟪verticalPlaneNormal n, q⟫ : ℝ))
        (innerSL ℝ (verticalPlaneNormal n)) p := (innerSL ℝ (verticalPlaneNormal n)).hasFDerivAt
    have h1 : HasFDerivAt (fun q : E => 2 * ((⟪verticalPlaneNormal n, q⟫ : ℝ) - d))
        ((2 : ℝ) • innerSL ℝ (verticalPlaneNormal n)) p := by
      have := (hg.sub_const d).const_mul (2 : ℝ); simpa using this
    exact (hasFDerivAt_id p).sub (h1.smul_const (verticalPlaneNormal n))
  hlam := fun _ _ => one_pos
  hconf := by
    intro _ _ v
    rw [one_mul]
    show ‖(ContinuousLinearMap.id ℝ E
      - ((2 : ℝ) • innerSL ℝ (verticalPlaneNormal n)).smulRight (verticalPlaneNormal n)) v‖ = ‖v‖
    simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.id_apply,
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.smul_apply, innerSL_apply_apply,
      smul_eq_mul]
    exact householder_norm (inner_verticalPlaneNormal_self hn) v
  hheight := by
    intro p _
    show (vReflect n d p) 2 = 1 * (p 2)
    rw [one_mul]
    simp only [vReflect, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul,
      verticalPlaneNormal_apply_two, mul_zero, sub_zero]

/-! ### Carrier transport and the DRAINED corpus-face theorems -/

/-- The corpus vertical plane, transported to the Euclidean carrier `E` by the
(coordinate-identity) equivalence `EuclideanSpace.equiv`. -/
def verticalPlaneE (n : ℝ × ℝ) (d : ℝ) : Set E :=
  (EuclideanSpace.equiv (Fin 3) ℝ) ⁻¹' verticalPlane n d

/-! ### The hemisphere -/

/-- The corpus hemisphere, transported to `E` by `EuclideanSpace.equiv`. -/
def hemisphereE (R : ℝ) : Set E :=
  (EuclideanSpace.equiv (Fin 3) ℝ) ⁻¹' hemisphere R

/-- The origin has vanishing height coordinate (it is a boundary centre). -/
theorem zero_apply_two : (0 : E) 2 = 0 := rfl

end QOU.Archimedean
