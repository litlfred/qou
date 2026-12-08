import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.GridPrimShift

/-!
# `WhiteheadSaddleClausen`, step 12 of 28: `whiteheadS_sin_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 whiteheadS_sin_pos
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- Both van der Veen sines are positive on the summation range (the two facts
    inside `whiteheadS_factor_pos`, in the `(π/N)`-argument form). -/
theorem whiteheadS_sin_pos {N n k j : ℕ} (hN : 2 ≤ N) (hj1 : 1 ≤ j) (hjn : j ≤ n)
    (hkn : k + n ≤ N - 1) :
    0 < Real.sin (((k : ℝ) + (j : ℝ)) * (π / N))
      ∧ 0 < Real.sin ((j : ℝ) * (π / N)) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hpi := Real.pi_pos
  have hpiN : (0 : ℝ) < π / N := by positivity
  have hj1' : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by
    have hjn' : j < N := by omega
    exact_mod_cast hjn'
  have hkjN : (k : ℝ) + (j : ℝ) < N := by
    have h : k + j < N := by omega
    have hc : ((k : ℝ) + (j : ℝ)) = ((k + j : ℕ) : ℝ) := by push_cast; ring
    rw [hc]; exact_mod_cast h
  have hk0 : (0 : ℝ) ≤ (k : ℝ) := by positivity
  refine ⟨Real.sin_pos_of_pos_of_lt_pi ?_ ?_, Real.sin_pos_of_pos_of_lt_pi ?_ ?_⟩
  · exact mul_pos (by linarith) hpiN
  · rw [show ((k : ℝ) + (j : ℝ)) * (π / N) = ((k : ℝ) + (j : ℝ)) * π / N by rw [mul_div_assoc],
        div_lt_iff₀ hNpos]; nlinarith [hkjN, hpi]
  · exact mul_pos (by linarith) hpiN
  · rw [show (j : ℝ) * (π / N) = (j : ℝ) * π / N by rw [mul_div_assoc], div_lt_iff₀ hNpos]
    nlinarith [hjN, hpi]

end QOU.Knot.WhiteheadSaddle
