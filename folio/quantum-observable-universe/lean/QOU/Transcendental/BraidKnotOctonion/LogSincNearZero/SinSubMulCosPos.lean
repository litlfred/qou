import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.AbsLogSincLe

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LogSincNearZero`, step 4 of 12: `sin_sub_mul_cos_pos_of_le_one`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 sin_sub_mul_cos_pos_of_le_one
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ### The derivative bound `|logSinc′ x| ≤ x` on `(0,1]` -/

/-- `sin x − x·cos x > 0` on `(0,1]`.  From `u(0) = 0` and `u′ = x·sin x > 0`. -/
theorem sin_sub_mul_cos_pos_of_le_one {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    0 < Real.sin x - x * Real.cos x := by
  have hderiv : ∀ y : ℝ, HasDerivAt (fun z : ℝ => Real.sin z - z * Real.cos z)
      (y * Real.sin y) y := by
    intro y
    have h := (Real.hasDerivAt_sin y).sub
      ((hasDerivAt_id y).mul (Real.hasDerivAt_cos y))
    refine h.congr_deriv ?_
    simp only [id]
    ring
  have hmono : StrictMonoOn (fun z : ℝ => Real.sin z - z * Real.cos z)
      (Set.Icc 0 1) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc 0 1)
      (fun y _ => ((hderiv y).continuousAt).continuousWithinAt) ?_
    intro y hy
    rw [interior_Icc, Set.mem_Ioo] at hy
    rw [(hderiv y).deriv]
    have hs : 0 < Real.sin y :=
      Real.sin_pos_of_pos_of_lt_pi hy.1 (by linarith [Real.two_le_pi, hy.2])
    exact mul_pos hy.1 hs
  have h0 : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl, by norm_num⟩
  have hxm : x ∈ Set.Icc (0 : ℝ) 1 := ⟨hx.le, hx1⟩
  simpa using hmono h0 hxm hx

end QOU.Knot.FigureEightVolume
