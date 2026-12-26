import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedFundamentalDomain

/-!
# The space of an ideal gluing: the value of a face form

A definition; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets
open QOU.Core.CuspChimney QOU.Core.CuspFrame QOU.Core.IdealTetSideForms
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareFaceStep

/-- The value at `y` of the form of the face `k` of the tile `(i, h)`. -/
noncomputable def faceVal {n : ℕ} (D : PlacedIdealGluing n) (y : Fin 3 → ℝ) (t : Fin n × SL2C) (k : Fin 4) : ℝ :=
  (pullSL (D.stdForms t.1 k) (t.2 * D.g t.1)⁻¹).eval (emb y)

end QOU.Archimedean.IdealPoincareGlobalStep
