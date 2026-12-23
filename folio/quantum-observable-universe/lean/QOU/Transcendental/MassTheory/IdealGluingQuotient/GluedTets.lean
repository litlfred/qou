import QOU.Transcendental.MassTheory.IdealGluingQuotient.FaceValue

/-!
# The space of an ideal gluing: the glued tetrahedra

A definition; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.HyperbolicVolume

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- The closed ideal tetrahedron `i` in its place. -/
abbrev ClosedTet (i : Fin n) := {p : ↥(upperHalf : Set (Fin 3 → ℝ)) // ∀ k, 0 ≤ faceVal D p.1 (i, 1) k}

/-- A point of the face `k` of the tetrahedron `i` is glued to its image under the face pairing. -/
def faceRel (a b : Σ i, ClosedTet D i) : Prop :=
  ∃ k, faceVal D a.2.1.1 (a.1, 1) k = 0 ∧ b.1 = (D.partner a.1 k).1 ∧ b.2.1.1 = poincareExt (D.pair a.1 k : SL2C) a.2.1.1

/-- **The space glued from the closed ideal tetrahedra along the face pairings**, with the quotient topology. -/
abbrev GluedTets := Quot (faceRel D)

end QOU.Archimedean.IdealPoincareGlobalStep
