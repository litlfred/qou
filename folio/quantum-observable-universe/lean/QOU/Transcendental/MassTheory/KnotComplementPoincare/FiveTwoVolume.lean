import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoConditions

/-!
# `KnotComplementPoincare`: `Vol(5₂)` from Poincaré's theorem

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T3 quotientVolume_fiveTwo_of_poincare
-/

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementPoincare

open MeasureTheory Set Matrix
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- **`FiveTwoFundamentalDomain` follows from Poincaré's theorem**, at Riley's root
`u₀ = 1 − y₁` (the root with `Im u₀ < 0`, matching the orientation of the shape `y₁`); the
pairing group is Riley's group by `QOU.Core.RileyPoincareWords.pairGroup₅₂`. -/
instance fiveTwoFundamentalDomain_of_poincare [hP : IdealPoincarePolyhedron] :
    FiveTwoFundamentalDomain hu₀ where
  exists_domain := by
    obtain ⟨hdisj, hfd⟩ := hP.tiles D52 D52_conditions
    rw [show D52.pairGroup = rileyGroup₅₂ hu₀ from pairGroup₅₂ hu₀] at hfd
    exact ⟨g52, fun _ => 0, hdisj, hfd⟩

/-- **`Vol(5₂)` from Poincaré's theorem.** -/
theorem quotientVolume_fiveTwo_of_poincare [IdealPoincarePolyhedron] :
    quotientVolume (rileyGroup₅₂ hu₀) = ENNReal.ofReal QOU.Knot.FiveTwoVolume.VOL_5_2 :=
  quotientVolume_fiveTwo hu₀

end QOU.Archimedean.KnotComplementPoincare
