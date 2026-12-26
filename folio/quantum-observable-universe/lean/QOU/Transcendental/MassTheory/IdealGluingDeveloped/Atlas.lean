import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevProjIsLocalHomeomorph
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ExistsDevSecEq
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsometryPoincareExt

/-!
# Hyperbolic atlases: definitions

Atlases of charts to `ℍ³` whose transition maps are isometries, and the charts that the developing map
gives. The overview is in `QOU.Transcendental.MassTheory.IdealGluingDeveloped`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.HyperbolicVolume QOU.FluidDynamics

/-- **A hyperbolic structure**, complete or not: charts to `ℍ³` that cover `X` and whose transition
maps agree near each point with an isometry of `ℍ³`. -/
structure IsHyperbolicAtlas {X : Type*} [TopologicalSpace X] (A : Set (OpenPartialHomeomorph X H3)) :
    Prop where
  cover : ∀ x, ∃ e ∈ A, x ∈ e.source
  transition : ∀ e ∈ A, ∀ e' ∈ A, ∀ x ∈ e.source, x ∈ e'.source →
    ∃ g : H3 → H3, Isometry g ∧ Function.Surjective g ∧ ∀ᶠ y in 𝓝 x, e' y = g (e y)

/-- **The charts of the glued space** are the inverses of the projection of the developed space,
followed by the developing map. -/
def devAtlas {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions) :
    Set (OpenPartialHomeomorph (GluedTets D) H3) :=
  {e | ∀ x ∈ e.source, ∃ a, devProj hC a = x ∧
    ∀ᶠ b in 𝓝 a, e (devProj hC b) = vecHomeo.symm (dev D b)}

end QOU.Archimedean.IdealPoincareGlobalStep
