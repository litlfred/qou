import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoQSeqBCSubOneNhdsGT
import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.PSeries

/-!
# `DilogPartBAEAssembly`, step 5 of 6: `epsBC_summable`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 epsBC_summable
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology

/-- `Σ_m ε_m < ∞` — the summable schedule (p-series, p = 2). -/
theorem epsBC_summable : Summable epsBC := by
  have hp : Summable (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) :=
    Real.summable_one_div_nat_pow.mpr (by norm_num)
  have h := (summable_nat_add_iff 1).mpr hp
  refine h.congr (fun m => ?_)
  unfold epsBC; push_cast; ring


end QOU.Archimedean
