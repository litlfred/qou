import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.CosSqStepAngle

/-!
# `KenyonChainKronReal`, step 2 of 11: `stepAngle_add_gt`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 stepAngle_add_gt
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
/-- **No straight strip.** `α_k + α_{k+1} > π/2` for every `k ≥ 1` and `q > 1`. -/
theorem stepAngle_add_gt (hq : 1 < q) (k : ℕ) :
    π / 2 < stepAngle q (k + 1) + stepAngle q (k + 2) := by
  /- `arctan a + arctan b > π/2` when `a, b > 0` and `a b > 1`. -/
  have arctan_add_gt {a b : ℝ} (ha : 0 < a) (hab : 1 < a * b) :
      π / 2 < Real.arctan a + Real.arctan b := by
    have h := Real.arctan_inv_of_pos ha
    have hb : a⁻¹ < b := by
      rw [inv_lt_iff_one_lt_mul₀' ha]; linarith
    have := Real.arctan_strictMono hb
    linarith
  have hq0 : q ≠ 0 := by positivity
  have r1 := stepRatio_pos hq k
  have r2 := stepRatio_pos hq (k + 1)
  apply arctan_add_gt (Real.sqrt_pos.mpr r1)
  rw [← Real.sqrt_mul r1.le]
  rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
  apply Real.sqrt_lt_sqrt zero_le_one
  have g := flat_strip_gap q hq0.isUnit (k + 1)
  have p1 := qIntBal_pos hq k
  have p2 := qIntBal_pos hq (k + 1)
  have p3 := qIntBal_pos hq (k + 2)
  have p4 := qIntBal_pos hq (k + 3)
  have p5 := qIntBal_pos hq (2 * (k + 1) + 2)
  have p6 := qIntBal_pos hq 1
  simp only [stepRatio]
  rw [div_mul_div_comm, one_lt_div (mul_pos p1 p2)]
  have e1 : k + 1 + 2 = k + 3 := rfl
  have e2 : k + 1 + 1 + 2 = k + 4 := rfl
  have e3 : k + 1 + 3 = k + 4 := rfl
  have e4 : 2 * (k + 1) + 3 = 2 * (k + 1) + 2 + 1 := rfl
  rw [e4] at g
  rw [e1, e2] at *
  rw [e3] at g
  nlinarith [mul_pos p6 p5]

end QOU.MassTheory.MTower.KenyonChainKron
