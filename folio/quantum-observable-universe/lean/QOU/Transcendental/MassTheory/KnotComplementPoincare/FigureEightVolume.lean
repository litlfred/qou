import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightConditions

/-!
# `KnotComplementPoincare`: `Vol(4₁)` from Poincaré's theorem

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T3 quotientVolume_figureEight_of_poincare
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

/-- **`FigureEightFundamentalDomain` follows from Poincaré's theorem.** The round-1 named
hypothesis is a consequence of the shared one plus the proved combinatorics; the pairing
group is Riley's group by `QOU.Core.RileyPoincareWords.pairGroup₄₁`. -/
instance figureEightFundamentalDomain_of_poincare [hP : IdealPoincarePolyhedron] :
    FigureEightFundamentalDomain where
  isFundamentalDomain := by
    have h := (hP.tiles D41 D41_conditions).2
    rw [show D41.pairGroup = rileyGroup₄₁ from pairGroup₄₁ omega_sq_add] at h
    have h0 : D41.region 0 = figureEightT₁ := rfl
    have h1 : D41.region 1 = figureEightT₂ := rfl
    have hU : (⋃ i, D41.region i) = figureEightT₁ ∪ figureEightT₂ := by
      ext p; simp [Fin.exists_fin_two, h0, h1]
    rwa [hU] at h

/-- **`Vol(4₁)` from Poincaré's theorem.** -/
theorem quotientVolume_figureEight_of_poincare [IdealPoincarePolyhedron] :
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 :=
  quotientVolume_figureEight

end QOU.Archimedean.KnotComplementPoincare
