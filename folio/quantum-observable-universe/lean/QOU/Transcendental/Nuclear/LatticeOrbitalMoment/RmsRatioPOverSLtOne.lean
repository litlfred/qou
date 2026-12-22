import QOU.Transcendental.Nuclear.LatticeOrbitalMoment
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic
import QOU.Core.LatticeOrbitalMoment

/-!
# `LatticeOrbitalMoment`, step 2 of 3: `rms_ratio_p_over_s_lt_one`

Split from `QOU.Transcendental.Nuclear.LatticeOrbitalMoment` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rms_ratio_p_over_s_lt_one
-/


namespace QOU.Nuclear.LatticeOrbitalMoment


/-- **0p inside 0s.** On one shared lattice with no index shift, the rms radius ratio of the
0p orbital (`ν = 3/2`) to the 0s orbital (`ν = 1/2`) is `√((1+p³)/(1+p)) < 1`. -/
theorem rms_ratio_p_over_s_lt_one {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) :
    Real.sqrt ((1 + p ^ 3) / (1 + p)) < 1 := by
  have hlt : 1 + p ^ 3 < 1 + p ^ 1 := msr_strictAnti hp0 hp1 (by norm_num)
  rw [pow_one] at hlt
  have hpos : (0 : ℝ) < 1 + p := by linarith
  rw [Real.sqrt_lt' one_pos, one_pow, div_lt_one hpos]
  exact hlt


end QOU.Nuclear.LatticeOrbitalMoment
