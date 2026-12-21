import QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal
import HeckeTemperleyLieb.ChannelRangeGrowthClass
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `ChannelRangeGrowthClassReal`, step 2 of 3: `massless_pair_sum_real`

Split from `QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 massless_pair_sum_real
-/


namespace QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal

open QOU.Hecke.ChannelRangeGrowthClass


/-- At zero real Yukawa decay `μ = 0`, all `n(n - 1)/2` pairs contribute with weight `exp(0) = 1`. -/
theorem massless_pair_sum_real (n : ℕ) :
    (n * (n - 1) : ℝ) / 2 * Real.exp (-0 : ℝ) = (n * (n - 1) : ℝ) / 2 := by
  simp


end QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal
