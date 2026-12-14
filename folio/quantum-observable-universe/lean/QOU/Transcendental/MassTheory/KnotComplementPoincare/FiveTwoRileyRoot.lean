import QOU.Core.RileyPoincareWords
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.KnotComplementVolume

/-!
# `KnotComplementPoincare`: Riley's `5₂` root `u₀ = 1 − y₁` in `ℂ`

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T2 hu₀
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

/-- Riley's parameter for `5₂` in terms of the shape: `u₀ = 1 − y₁`. -/
noncomputable def u₀ : ℂ := 1 - QOU.Knot.FiveTwoVolume.fiveTwoShape

/-- **`u₀` is a root of Riley's `5₂` polynomial** (from the shape cubic
`y³ − 2y² + 3y − 1` at the located complex root `y₁`). -/
theorem hu₀ : u₀ ^ 3 - u₀ ^ 2 + 2 * u₀ - 1 = 0 := by
  unfold u₀; linear_combination (-1 : ℂ) * QOU.Knot.FiveTwoVolume.fiveTwoShape_cubic

end QOU.Archimedean.KnotComplementPoincare
