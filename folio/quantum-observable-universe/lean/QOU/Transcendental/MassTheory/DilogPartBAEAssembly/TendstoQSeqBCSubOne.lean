import QOU.Transcendental.MassTheory.DilogPartBAEAssembly
import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.PSeries

/-!
# `DilogPartBAEAssembly`, step 2 of 6: `tendsto_qSeqBC_sub_one`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_qSeqBC_sub_one
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology

/-- `q_m − 1 = 1/(m+1) → 0`. -/
theorem tendsto_qSeqBC_sub_one : Tendsto (fun m : ℕ => qSeqBC m - 1) atTop (𝓝 0) := by
  have hden : Tendsto (fun m : ℕ => (m : ℝ) + 1) atTop atTop :=
    tendsto_atTop_add_const_right _ 1 (tendsto_natCast_atTop_atTop (R := ℝ))
  have hinv : Tendsto (fun m : ℕ => ((m : ℝ) + 1)⁻¹) atTop (𝓝 0) :=
    Tendsto.inv_tendsto_atTop hden
  refine hinv.congr (fun m => ?_)
  rw [qSeqBC_sub_one, one_div]


end QOU.Archimedean
