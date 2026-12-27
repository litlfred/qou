import QOU.Transcendental.MassTheory.IdealPoincareFaceStep
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedVertexData
import QOU.Transcendental.MassTheory.PlacedTets.FaceForms
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar

/-!
# Ideal tetrahedra as simplices: `face_forms_dual`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `face_forms_dual`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.UnitSphereInversion
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealFaceForm
open QOU.Core.IdealTetHermitianFaces QOU.Core.MobiusDivisionRing
open QOU.Archimedean.IdealPoincareFaceStep
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The face forms of a placed tetrahedron are dual to its vertices**: the form of the face `k` is zero at the other
vertices and positive at the vertex `k`. -/
theorem face_forms_dual {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions) (i : Fin n) (k : Fin 4) :
    (∀ m, m ≠ k → qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (D.vtx (i, m)) = 0) ∧
      0 < qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (D.vtx (i, k)) :=
  face_forms D hC.faces i k

end QOU.Archimedean.IdealPoincareGlobalStep
