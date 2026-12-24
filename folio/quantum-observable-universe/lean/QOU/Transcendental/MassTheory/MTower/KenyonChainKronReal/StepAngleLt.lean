import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.TurningPos

/-!
# `KenyonChainKronReal`, step 4 of 11: `stepAngle_lt`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 stepAngle_lt
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
/-- **The step angle strictly decreases:** `α_{k+1} < α_k` for `k ≥ 1`. -/
theorem stepAngle_lt (hq : 1 < q) (k : ℕ) : stepAngle q (k + 2) < stepAngle q (k + 1) := by
  have hq0 : q ≠ 0 := by positivity
  apply Real.arctan_strictMono
  apply Real.sqrt_lt_sqrt (stepRatio_pos hq (k + 1)).le
  have g := step_decrease_gap q hq0.isUnit (by
    rw [Ring.inverse_eq_inv']
    refine IsUnit.mk0 _ ?_
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith) (k + 1)
  have p1 := qIntBal_pos hq k
  have p2 := qIntBal_pos hq (k + 1)
  have p6 := qIntBal_pos hq 1
  simp only [stepRatio]
  rw [div_lt_div_iff₀ p2 p1]
  have e1 : k + 2 + 2 = k + 1 + 3 := rfl
  have e2 : k + 1 + 2 = k + 1 + 1 + 1 := rfl
  rw [e1]
  nlinarith

end QOU.MassTheory.MTower.KenyonChainKron
