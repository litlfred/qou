import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorphOfEdge

/-!
# Ideal tetrahedra as simplices: `gluedTets_homeomorph`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `gluedTets_homeomorph`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.UnitSphereInversion
open QOU.Core.SimplexGluing QOU.Core.HermitianCone QOU.Core.IdealGluingCombinatorics QOU.Core.IdealFaceForm
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The glued ideal tetrahedra are the glued simplices without their vertices.** -/
theorem gluedTets_homeomorph {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) :
    ∃ e : Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 ≃ₜ GluedTets D,
      ∃ φ : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i,
        (∀ i p, e (Glue.pt _ i p) = Quot.mk _ ⟨i, φ i p⟩) ∧
        (∀ i p k, p.coord k = 0 ↔ faceVal D (φ i p).1.1 (i, 1) k = 0) :=
  gluedTets_homeomorph_of_edge D hC.toEdgeConditions

end QOU.Archimedean.IdealPoincareGlobalStep
