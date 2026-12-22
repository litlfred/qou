import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.MeasurableSetNormalTet

/-!
# A placed ideal tetrahedron is measurable

Content sibling of `prop:thurston-volume-additivity`, step 2 of its proof.

Archimedean step: T3 `measurableSet_placedTet`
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

/-- A placed tetrahedron is measurable. -/
lemma measurableSet_placedTet (g : SL2C) (t : ℝ) (z : ℂ) : MeasurableSet (placedTet g t z) :=
  (isVolumeIsometry_poincareExt g.2).measurableSet_image
    (measurableSet_normalTet t z) (normalTet_subset t z)

end QOU.Archimedean.ThurstonVolumeAdditivity
