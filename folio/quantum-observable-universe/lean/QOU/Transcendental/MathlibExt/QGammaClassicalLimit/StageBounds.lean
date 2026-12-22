import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.QGammaRealAddNat

/-!
# `QGammaClassicalLimit`, step 11 of 19: `stage_bounds`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 stage_bounds
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- The two-sided bound of `Γ_q(x)`, `0 < x < 1`, by stages continuous in `q`. -/
theorem stage_bounds (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) (hx1 : x < 1) (n : ℕ) :
    stage q x n * (qBracket q (n + 1) * qBracket q (n + 1 + x) ^ (x - 1)) ≤ qGammaReal q x ∧
    qGammaReal q x ≤ stage q x n * qBracket q (n + 1) ^ x := by
  have hP : 0 < ∏ i ∈ range (n + 1), qBracket q (x + i) :=
    prod_pos fun i _ => qBracket_pos h0 h1 (by positivity)
  have hn : (0 : ℝ) < n + 1 := by positivity
  have hb := qBracket_pos h0 h1 hn
  have hb' := qBracket_pos h0 h1 (by positivity : 0 < (n : ℝ) + 1 + x)
  have hG : qGammaReal q (n + 1) = ∏ i ∈ range n, qBracket q (1 + i) := by
    rw [add_comm, qGammaReal_add_nat h0 h1 one_pos, qGammaReal_one h0 h1, mul_one]
  have hGpos : 0 < qGammaReal q (n + 1) := qGammaReal_pos h0 h1 hn
  have hX : qGammaReal q (n + 1 + x) =
      (∏ i ∈ range (n + 1), qBracket q (x + i)) * qGammaReal q x := by
    rw [← qGammaReal_add_nat h0 h1 hx]; congr 1; push_cast; ring
  have hXpos : 0 < qGammaReal q (n + 1 + x) := qGammaReal_pos h0 h1 (by positivity)
  constructor
  · have h := qGammaReal_logConvex h0 h1 (x := n + 1 + x) (y := n + 1 + x + 1) (a := x)
      (b := 1 - x) (by positivity) (by positivity) hx (by linarith) (by ring)
    rw [show x * (n + 1 + x) + (1 - x) * (n + 1 + x + 1) = (n + 1 : ℝ) + 1 by ring,
      qGammaReal_add_one h0 h1 hn, qGammaReal_add_one h0 h1 (by positivity : 0 < (n:ℝ) + 1 + x),
      Real.mul_rpow hb'.le hXpos.le, mul_left_comm, ← Real.rpow_add hXpos,
      show x + (1 - x) = 1 by ring, Real.rpow_one, hX, hG] at h
    rw [stage, div_mul_eq_mul_div, div_le_iff₀ hP]
    have hinv : qBracket q (n + 1 + x) ^ (1 - x) * qBracket q (n + 1 + x) ^ (x - 1) = 1 := by
      rw [← Real.rpow_add hb']; simp
    have h' := mul_le_mul_of_nonneg_right h (Real.rpow_nonneg hb'.le (x - 1))
    linear_combination h' + (∏ i ∈ range (n + 1), qBracket q (x + i)) * qGammaReal q x * hinv
  · have h := qGammaReal_logConvex h0 h1 (x := n + 1) (y := n + 1 + 1) (a := 1 - x) (b := x)
      hn (by positivity) (by linarith) hx (by ring)
    rw [show (1 - x) * (n + 1) + x * (n + 1 + 1) = (n : ℝ) + 1 + x by ring,
      qGammaReal_add_one h0 h1 hn, Real.mul_rpow hb.le hGpos.le, mul_left_comm,
      ← Real.rpow_add hGpos, show 1 - x + x = 1 by ring, Real.rpow_one, hX, hG] at h
    rw [stage, div_mul_eq_mul_div, le_div_iff₀ hP]
    linarith

end MathlibExt.QGammaClassicalLimit
