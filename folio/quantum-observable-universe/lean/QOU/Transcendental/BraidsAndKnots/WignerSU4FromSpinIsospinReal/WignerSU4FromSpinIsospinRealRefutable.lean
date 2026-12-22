import QOU.Transcendental.BraidsAndKnots.WignerSU4FromSpinIsospinReal
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.WignerSU4FromSpinIsospin

/-!
# `WignerSU4FromSpinIsospinReal`, step 2 of 3: `wignerSU4FromSpinIsospinReal_refutable`

Split from `QOU.Transcendental.BraidsAndKnots.WignerSU4FromSpinIsospinReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wignerSU4FromSpinIsospinReal_refutable
-/


namespace QOU.BraidsAndKnots


theorem wignerSU4FromSpinIsospinReal_refutable :
    ¬ WignerSU4FromSpinIsospinReal 1 (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => 1) := by
  intro hc
  have h := hc.capacity_from_plancherel 0
  norm_num at h


end QOU.BraidsAndKnots
