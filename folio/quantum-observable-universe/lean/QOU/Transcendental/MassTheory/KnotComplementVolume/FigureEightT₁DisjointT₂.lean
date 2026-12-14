import QOU.Transcendental.MassTheory.KnotComplementVolume.FigureEightT₂Subset

/-!
# `KnotComplementVolume`, step 5 of 9: `figureEightT₁_disjoint_T₂`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T3 figureEightT₁_disjoint_T₂
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **`T₁` and `T₂` are disjoint** (so in particular they overlap in a null set). -/
theorem figureEightT₁_disjoint_T₂ : Disjoint figureEightT₁ figureEightT₂ :=
  Set.disjoint_left.mpr fun p h₁ h₂ =>
    lt_asymm (show p 1 < 0 from figureEightT₁_subset h₁) (show 0 < p 1 from figureEightT₂_subset h₂)

end QOU.Archimedean.KnotComplementVolume
