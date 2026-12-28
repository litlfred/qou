/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.Genus4TangentSpinSqrtExists

/-!
# `κ₀ = e` on the genus-4 model and on Bring's 24-vertex triangulation

Bean `qou-n2aa` (Route Z). The level-0 obstruction of the brane tower is the obstruction to
lifting the circle bundle `ξ` through the central extension `0 → ℤ → ℝ → U(1) → 1`. Two
theorems give it:

* `CechChernGoodCoverLift.principalCircleChernCechH2Hom_eq_zero_iff`: on a good cover a
  `U(1)` class lifts to `ℝ` exactly when its Čech Chern class in `H²(U, ℤ)` vanishes, so the
  obstruction `κ₀` is the first Chern class `c₁(ξ)`.
* `TriSurface.deg_chern_tangentCocycle`: for the tangent cocycle of any valid triangulated
  surface `S.Surf`, the degree of that class is the face sum `∑ f, S.faceChernInt f`.

This file names the resulting integer on two triangulations: `kappaZeroModel` on the
19-vertex genus-4 surface `Genus4.genus4`, and `kappaZeroBring` on Bring's 24-vertex,
90-edge, 60-triangle surface `Bring.bring`. Both are `V − E + F = 2 − 2·4 = −6`, proved.

What stays a citation, not a theorem: that `Bring.bring.Surf` is Bring's curve as a
topological surface. `QOU.Brings.A5Action` proves that `A₅` acts on the triangulation with
signature `(0; 2, 5, 5)`; that such a surface is Bring's curve (Riemann existence, and one class of
`(2, 5, 5)` generating vectors under `Aut(A₅)`) is the named premise
`BringCurveRealisesTriangulation`, which has no instance (bean `qou-mlo7`).

No `sorry`, no custom axiom, no empirical input.

-- Ref: [milnor-stasheff1974] J. Milnor, J. Stasheff, Characteristic Classes (1974), Cor. 11.12
-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010)
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou item 2 (beans qou-n2aa, qou-mlo7)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

open CechGerbe

/-- **Cited premise: the triangulation is Bring's curve.** `X` stands for the topological surface
underlying Bring's curve; the class asserts that the realisation of the 24-vertex triangulation
`Bring.bring` is homeomorphic to it.

The supporting argument: `QOU.Brings.A5Action` proves by kernel computation that `A₅` acts on
`Bring.bring`, preserving its oriented triangles, with signature `(0; 2, 5, 5)`. A compact
Riemann surface with an `A₅`-action of that signature is determined by its generating vector
(Riemann existence), and the generating vectors of type `(2, 5, 5)` in `A₅` form one class
under `Aut(A₅) = S₅`, so the surface is Bring's curve. Those two steps are cited, not proved;
no instance of this class is given.

-- Ref: [edge1978] W. L. Edge, Bring's curve, J. London Math. Soc. (2) 18 (1978)
-- Ref: [broughton1991] S. A. Broughton, Classifying finite group actions on surfaces of low
--   genus, J. Pure Appl. Algebra 69 (1991) -/
class BringCurveRealisesTriangulation (X : Type*) [TopologicalSpace X] : Prop where
  /-- The realisation of Bring's 24-vertex triangulation is homeomorphic to `X`. -/
  homeo : Nonempty (Bring.bring.Surf ≃ₜ X)

/-- `κ₀` on the genus-4 model: the degree of the Čech first Chern class of the tangent cocycle,
i.e. of the obstruction to lifting it through `ℤ → ℝ → U(1)`. -/
noncomputable def kappaZeroModel : ℤ :=
  (Genus4.genus4.kummerSurfaceData 1).deg
    (cechClass (Cov := SupForm.IsOpenCover (X := Genus4.genus4.Surf)) Genus4.genus4.cover
      Genus4.genus4.cover_isOpenCover
      (chernTwoCocycle Genus4.genus4.tangentCocycle Genus4.genus4.tangentRealLift
        Genus4.genus4.isRealLift_tangent))

/-- `κ₀` on Bring's 24-vertex triangulation, defined the same way. -/
noncomputable def kappaZeroBring : ℤ :=
  (Bring.bring.kummerSurfaceData 1).deg
    (cechClass (Cov := SupForm.IsOpenCover (X := Bring.bring.Surf)) Bring.bring.cover
      Bring.bring.cover_isOpenCover
      (chernTwoCocycle Bring.bring.tangentCocycle Bring.bring.tangentRealLift
        Bring.bring.isRealLift_tangent))

/-- **`κ₀ = e` on the model**, as `V − E + F = 19 − 75 + 50` and as `2 − 2g` at `g = 4`. -/
example : kappaZeroModel = (19 : ℤ) - 75 + 50 ∧ kappaZeroModel = 2 - 2 * 4 := by
  have h : kappaZeroModel = -6 :=
    (Genus4.genus4.deg_chern_tangentCocycle 1).trans Genus4.sum_faceChernInt
  exact ⟨by rw [h]; norm_num, by rw [h]; norm_num⟩

/-- **`κ₀ = e` on Bring's triangulation**, as `V − E + F = 24 − 90 + 60` and as `2 − 2g` at
`g = 4`. No premise: the degree is computed on Bring's own triangulation. -/
example : kappaZeroBring = (24 : ℤ) - 90 + 60 ∧ kappaZeroBring = 2 - 2 * 4 := by
  have h : kappaZeroBring = (24 : ℤ) - 90 + 60 :=
    (Bring.bring.deg_chern_tangentCocycle 1).trans Bring.bring_sum_faceChernInt
  exact ⟨h, by rw [h]; norm_num⟩

end CentralExtension.Cech.TriSurface
