import QOU.Transcendental.MassTheory.GammaGammaIsospinChannel.SignPatternForcesDeuteronFloor

/-!
# The γγ bond combined with the isospin projectors: the archimedean step

The algebraic part of this module lives in `QOU.Core.GammaGammaIsospinChannel` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `signPattern_forces_deuteron_floor` (and its `_of_le` form, which uses `Real.log`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `GammaGammaIsospinChannel/`, one
archimedean step each (issue #12834).

Archimedean step: T3 signPattern_forces_deuteron_floor_of_le
-/

namespace QOU.Mass.GammaGammaIsospinChannel
section Binding

/-- The same floor stated against a ceiling on the bare deviation: if `μ_G − 1 ≤ ε`,
the C1 sign pattern forces `B_{T=0} > α·log(1/ε)`. -/
theorem signPattern_forces_deuteron_floor_of_le (α μp μm μG ε : ℝ) (hα : 0 < α)
    (hsum : μp + μm = μG) (hp : 1 < μp) (hm : 0 < μm) (hε : μG - 1 ≤ ε) :
    α * Real.log (1 / ε) < -α * Real.log μm := by
  have hlt : μm < μG - 1 := minus_lt_of_signPattern μp μm μG hsum hp
  have hG1 : 0 < μG - 1 := lt_trans hm hlt
  have hmε : μm < ε := lt_of_lt_of_le hlt hε
  have hlog : Real.log μm < Real.log ε := Real.log_lt_log hm hmε
  rw [one_div, Real.log_inv]
  nlinarith

end Binding

end QOU.Mass.GammaGammaIsospinChannel
