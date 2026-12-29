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

`Bring.bring.Surf` is Bring's curve as a topological surface:
`QOU.Brings.CurveChambers.bring_curve_homeo` gives a homeomorphism from it to every compact Riemann
surface embedded in `ℙ⁴` with the equations `∑ zᵢ = ∑ zᵢ² = ∑ zᵢ³ = 0`.

No `sorry`, no custom axiom, no empirical input.

-- Ref: [milnor-stasheff1974] J. Milnor, J. Stasheff, Characteristic Classes (1974), Cor. 11.12
-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010)
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou item 2 (beans qou-n2aa, qou-mlo7)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

open CechGerbe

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
