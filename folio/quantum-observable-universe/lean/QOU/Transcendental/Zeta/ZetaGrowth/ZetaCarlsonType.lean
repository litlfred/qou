import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonHasType
import QOU.Transcendental.Zeta.ZetaGrowth
import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `ZetaGrowth`, step 7 of 8: `zetaCarlsonType`

Split from `QOU.Transcendental.Zeta.ZetaGrowth` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZetaGrowth.lean`, which holds step 1.

Archimedean step: T1 zetaCarlsonType
-/

open Complex Filter Topology MeasureTheory Set
namespace QOU.Transcendental.Zeta.ZetaGrowth
open QOU.Transcendental.Zeta.CarlsonReduction

/-- **`ZetaCarlsonType` holds**: `ζ(−s)/Γ(1+s)` has exponential type `π/2 + 1 < π` on
`Re s ≥ 0`. -/
theorem zetaCarlsonType : ZetaCarlsonType :=
  ⟨Real.pi / 2 + 1, by linarith [Real.pi_gt_three], zetaCarlson_hasType⟩

end QOU.Transcendental.Zeta.ZetaGrowth
