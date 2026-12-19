import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoQSeqBCOne
import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.PSeries

/-!
# `DilogPartBAEAssembly`, step 4 of 6: `tendsto_qSeqBC_sub_one_nhdsGT`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_qSeqBC_sub_one_nhdsGT
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology

/-- `q_m − 1 → 0⁺` (one-sided). -/
theorem tendsto_qSeqBC_sub_one_nhdsGT :
    Tendsto (fun m : ℕ => qSeqBC m - 1) atTop (𝓝[>] (0 : ℝ)) := by
  rw [tendsto_nhdsWithin_iff]
  refine ⟨tendsto_qSeqBC_sub_one, ?_⟩
  filter_upwards with m
  simp only [Set.mem_Ioi]; exact qSeqBC_sub_one_pos m


end QOU.Archimedean
