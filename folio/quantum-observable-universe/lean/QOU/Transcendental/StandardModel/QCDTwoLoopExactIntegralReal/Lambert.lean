import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal.IntegratedMu

/-!
# `QCDTwoLoopExactIntegralReal`, step 3 of 4: `qcdTwoLoop_lambert`

Split from `QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal` so that each module carries one archimedean step
(transcendental per-theorem strangler). The file's overview is in
`QCDTwoLoopExactIntegralReal.lean`.

Archimedean step: T3 qcdTwoLoop_lambert
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- **Lambert form of the inversion.** For `r > 0` and `u > −r`, put `y = 1 + u/r`.
Then `Φ(u) = C` iff `y − ln y = 1 + C/r`. In that case `w = −y` solves
`w e^w = −e^(−1−C/r)`, `u = −r(1 + w)`, and `u > 0` forces `w < −1` (the `W₋₁`
branch). -/
theorem qcdTwoLoop_lambert {r u C : ℝ} (hr : 0 < r) (hu : -r < u) :
    (qcdTwoLoopPotential r u = C ↔ (1 + u / r) - Real.log (1 + u / r) = 1 + C / r) ∧
    (qcdTwoLoopPotential r u = C →
      (-(1 + u / r)) * Real.exp (-(1 + u / r)) = -Real.exp (-1 - C / r) ∧
      u = -r * (1 + -(1 + u / r)) ∧ (0 < u → -(1 + u / r) < -1)) := by
  have hr0 : r ≠ 0 := hr.ne'
  set y := 1 + u / r with hy
  have hypos : 0 < y := by
    rw [hy]
    have : -1 < u / r := by rw [lt_div_iff₀ hr]; linarith
    linarith
  have huy : u = r * (y - 1) := by rw [hy]; field_simp; ring
  have hiff : qcdTwoLoopPotential r u = C ↔ y - Real.log y = 1 + C / r := by
    rw [qcdTwoLoopPotential, ← hy]
    constructor
    · intro h
      rw [← h, huy]; field_simp; ring
    · intro h
      have : C = r * (y - Real.log y - 1) := by rw [h]; field_simp; ring
      rw [this, huy]; ring
  refine ⟨hiff, fun h => ⟨?_, ?_, ?_⟩⟩
  · have hl := hiff.mp h
    have hlog : Real.log y = y - 1 - C / r := by linarith
    have hey : Real.exp (Real.log y) = y := Real.exp_log hypos
    rw [hlog] at hey
    have : Real.exp (-y) * y = Real.exp (-1 - C / r) := by
      have he : Real.exp (-1 - C / r) = Real.exp (y - 1 - C / r) * Real.exp (-y) := by
        rw [← Real.exp_add]; congr 1; ring
      rw [he, hey]; ring
    linarith [this]
  · rw [huy]; ring
  · intro hu0
    have : 0 < u / r := div_pos hu0 hr
    linarith

end QOU.Transcendental.StandardModel
