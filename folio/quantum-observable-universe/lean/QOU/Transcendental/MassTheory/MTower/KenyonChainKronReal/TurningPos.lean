import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.StepAngleAddGt

/-!
# `KenyonChainKronReal`, step 3 of 11: `turning_pos`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 turning_pos
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
/-- The boundary turning `τ_{k+1} = 2(α_k + α_{k+1}) − π` at rung vertex `k + 1` (`k ≥ 1`). -/
noncomputable def turning (q : ℝ) (k : ℕ) : ℝ := 2 * (stepAngle q k + stepAngle q (k + 1)) - π

theorem turning_pos (hq : 1 < q) (k : ℕ) : 0 < turning q (k + 1) := by
  have := stepAngle_add_gt hq k
  unfold turning; linarith

end QOU.MassTheory.MTower.KenyonChainKron
