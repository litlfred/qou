import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.MeasurableSetPlacedIdealTet

/-!
# `HyperbolicManifoldVolume`, step 6 of 11: `hypVolume_placedIdealTet`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 hypVolume_placedIdealTet
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **Milnor's formula for a placed ideal tetrahedron.** Its hyperbolic volume is
`Λ(α) + Λ(β) + Λ(γ)`, by `SL(2, ℂ)`-invariance and
`OrthoschemeTiling.hypVolume_chimney_inscribedTriangle`. -/
theorem hypVolume_placedIdealTet (g : SL2C) (t : ℝ) {α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < Real.pi / 2) (hβ : β < Real.pi / 2) (hγ : γ < Real.pi / 2)
    (hsum : α + β + γ = Real.pi) :
    hypVolume (placedIdealTet g t α β γ) = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rw [placedIdealTet, hypVolume_poincareExt_image g.2
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 t α β γ) 1)
    (chimney_subset_upperHalfSpace _ _)]
  exact hypVolume_chimney_inscribedTriangle one_pos hα0 hβ0 hγ0 hα hβ hγ hsum

end QOU.Archimedean.HyperbolicManifoldVolume
