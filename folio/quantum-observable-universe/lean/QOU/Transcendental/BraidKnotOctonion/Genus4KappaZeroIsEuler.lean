/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-!
# `κ₀ = e` on the genus-4 model, and the named premise that carries it to Bring's surface

Bean `qou-n2aa` (Route Z). The level-0 obstruction of the brane tower is the obstruction to
lifting the circle bundle `ξ` through the central extension `0 → ℤ → ℝ → U(1) → 1`. Two
theorems already on main give it:

* `CechChernGoodCoverLift.principalCircleChernCechH2Hom_eq_zero_iff`: on a good cover a
  `U(1)` class lifts to `ℝ` exactly when its Čech Chern class in `H²(U, ℤ)` vanishes, so the
  obstruction `κ₀` is the first Chern class `c₁(ξ)`.
* `deg_chern_tangentCocycle_genus4`: for the tangent cocycle of the genus-4 triangulation
  `Genus4.Surf` (19 vertices, 75 edges, 50 faces) the degree of that class is `−6`.

This file names the resulting integer `kappaZeroModel`, checks it is `V − E + F` and
`2 − 2g` at `g = 4`, and records the one step not yet formalised:
that the degree is a homeomorphism invariant, so Bring's surface, which is homeomorphic to
`Genus4.Surf`, has the same `κ₀`. That step is the premise class
`BringKappaZeroAgreesWithModel`, with no instance; fix bean `qou-mlo7`.

No `sorry`, no custom axiom, no empirical input.

-- Ref: [milnor-stasheff1974] J. Milnor, J. Stasheff, Characteristic Classes (1974), Cor. 11.12
-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010)
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou item 2 (bean qou-n2aa)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.Genus4

open CechGerbe

/-- `κ₀` on the genus-4 model: the degree of the Čech first Chern class of the tangent cocycle
`tangentCocycle4`, i.e. of the obstruction to lifting it through `ℤ → ℝ → U(1)`. -/
noncomputable def kappaZeroModel : ℤ :=
  (kummerSurfaceData_genus4 1).deg
    (cechClass (Cov := SupForm.IsOpenCover (X := Surf)) cover4 cover4_isOpenCover
      (chernTwoCocycle tangentCocycle4 tangentRealLift4 isRealLift_tangent4))

/-- **`κ₀ = e` on the model.** `deg_chern_tangentCocycle_genus4 1` is the statement
`kappaZeroModel = −6`; checked here as `V − E + F = 19 − 75 + 50` and as `2 − 2g` at `g = 4`.
(Stated as an `example`: the named theorem is `deg_chern_tangentCocycle_genus4`, and this module
adds no algebraic declaration to `QOU/Transcendental/`.) -/
example : kappaZeroModel = (19 : ℤ) - 75 + 50 ∧ kappaZeroModel = 2 - 2 * 4 := by
  have h : kappaZeroModel = -6 := deg_chern_tangentCocycle_genus4 1
  exact ⟨by rw [h]; norm_num, by rw [h]; norm_num⟩

/-- **Named premise (not proved here).** The degree of the tangent Chern class is a
homeomorphism invariant of closed oriented surfaces, so the level-0 obstruction `κ` of Bring's
surface (genus `4`) equals that of the genus-4 model. No instance is given. Fix bean
`qou-mlo7`. -/
class BringKappaZeroAgreesWithModel (κ : ℤ) : Prop where
  agrees : κ = kappaZeroModel

/-- **`κ₀ = e` on Bring's surface, conditional on the named premise.** -/
example (κ : ℤ) [h : BringKappaZeroAgreesWithModel κ] : κ = 2 - 2 * 4 := by
  rw [h.agrees, show kappaZeroModel = -6 from deg_chern_tangentCocycle_genus4 1]
  norm_num

end CentralExtension.Cech.Genus4
