import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBoundOfOneLt
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBound
import QOU.Transcendental.Zeta.ZetaGrowth.NormCosLeExpAbsIm
import QOU.Transcendental.Zeta.ZetaGrowth.NormZetaOneAddLe
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonEq
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonHasType

/-!
# `zetaCarlsonType`

One link of `QOU.Transcendental.Zeta.ZetaGrowth`:
Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
