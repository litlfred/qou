import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoQSeqBCSubOne
import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.PSeries

/-!
# `DilogPartBAEAssembly`, step 3 of 6: `tendsto_qSeqBC_one`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_qSeqBC_one
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology

theorem tendsto_qSeqBC_one : Tendsto qSeqBC atTop (𝓝 1) := by
  have h : Tendsto (fun m : ℕ => 1 + (qSeqBC m - 1)) atTop (𝓝 (1 + 0)) :=
    tendsto_const_nhds.add tendsto_qSeqBC_sub_one
  simp only [add_zero] at h
  refine h.congr (fun m => ?_)
  ring


end QOU.Archimedean
