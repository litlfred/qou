import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.DirectRungClosureFailsQ

/-!
# `KenyonChainKronReal`, step 9 of 11: `stripTan_mass`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 stripTan_mass
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
/-- `t = √(([2] − 2)/2)`. -/
noncomputable def stripTan (q : ℝ) : ℝ := Real.sqrt ((q + q⁻¹ - 2) / 2)

theorem stripTan_mass (hq : 1 < q) : 2 * stripTan q ^ 2 = q + q⁻¹ - 2 := by
  have h := unknot_series_nonneg (show 0 < q by linarith)
  rw [stripTan, Real.sq_sqrt (by linarith)]; ring

end QOU.MassTheory.MTower.KenyonChainKron
