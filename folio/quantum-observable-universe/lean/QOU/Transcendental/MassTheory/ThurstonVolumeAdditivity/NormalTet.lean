import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesUnconditional
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEqSum

/-!
# Ideal tetrahedra by shape

Content sibling of `prop:thurston-volume-additivity`, step 2 of its proof: Milnor's normalised
ideal tetrahedron of shape `z`, its images under `SL(2, ℂ)`, and that it lies in `ℍ³`.

Archimedean step: T3 `normalTet_subset`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- Milnor's normalised ideal tetrahedron of shape `z`: one vertex at `∞`, the other three
on the unit circle, dihedral angles `arg z`, `arg 1/(1−z)`, `arg (1 − 1/z)`. The base
angle `t` turns it about the vertical axis. -/
noncomputable def normalTet (t : ℝ) (z : ℂ) : Set (Fin 3 → ℝ) :=
  idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * tetAngle₃ z))
    (circlePoint 1 (t + 2 * tetAngle₃ z + 2 * tetAngle₁ z))

/-- The ideal tetrahedron of shape `z` placed in `ℍ³` by `g ∈ SL(2, ℂ)`. -/
noncomputable def placedTet (g : SL2C) (t : ℝ) (z : ℂ) : Set (Fin 3 → ℝ) :=
  poincareExt g.1 '' normalTet t z

/-- The normalised tetrahedron lies above the plane at infinity. -/
lemma normalTet_subset (t : ℝ) (z : ℂ) : normalTet t z ⊆ upperHalfSpace := fun p hp =>
  lt_of_le_of_lt (Real.sqrt_nonneg _) (mem_idealTetrahedron.1 hp).1

end QOU.Archimedean.ThurstonVolumeAdditivity
