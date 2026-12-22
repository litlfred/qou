import QOU.Transcendental.Nuclear.NucleonDownQuarkStrandGibbs.ThroughSplit
import QOU.Nuclear.NucleonDownQuarkStrand
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NucleonDownQuarkStrandGibbs`, step 3 of 3: `curl_split_eq_twice_through`

Split from `QOU.Transcendental.Nuclear.NucleonDownQuarkStrandGibbs` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 curl_split_eq_twice_through
-/


namespace QOU.Nuclear.NucleonDownQuarkStrand


theorem curl_split_eq_twice_through (q E : ℝ) (hq : 0 < q) :
    E * Real.log (zD q / zbarD q) = 2 * (E * Real.log (q / q⁻¹)) := by
  rw [curl_split q E hq, through_split q E hq]; ring


end QOU.Nuclear.NucleonDownQuarkStrand
