import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.NormalTet

/-!
# The normalised ideal tetrahedron is measurable

Content sibling of `prop:thurston-volume-additivity`, step 2 of its proof.

Archimedean step: T3 `measurableSet_normalTet`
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

/-- The normalised tetrahedron is measurable. -/
lemma measurableSet_normalTet (t : ℝ) (z : ℂ) : MeasurableSet (normalTet t z) := by
  have hv : ∀ b c i : ℝ × ℝ, MeasurableSet (verticalHalfSpaceThrough b c i) := by
    intro b c i
    simp only [QOU.Core.SignedAreaVerticalPlane.verticalHalfSpaceThrough,
      QOU.Core.SignedAreaVerticalPlane.sarea]
    exact measurableSet_lt (by fun_prop) (by fun_prop)
  have hh : MeasurableSet (hemisphereExterior 1) := by
    unfold hemisphereExterior
    exact measurableSet_lt (by fun_prop) (by fun_prop)
  exact ((hh.inter (hv _ _ _)).inter (hv _ _ _)).inter (hv _ _ _)

end QOU.Archimedean.ThurstonVolumeAdditivity
