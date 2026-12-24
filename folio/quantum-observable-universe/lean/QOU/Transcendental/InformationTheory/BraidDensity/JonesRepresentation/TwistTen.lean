import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.JonesRelation

/-!
# twist ten

For `r = 10` the third power of the full twist on three strands has two eigenvalues at angle `π /
5`.

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `twist_ten`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Main

variable {r : ℕ}

/-- **The unitary Jones representation** of the braid group on `n + 1` strands at `q`, with
`q ^ 2 = e^{±2πi/r}`. -/
noncomputable def jones (hr : 3 ≤ r) {q : ℂ} (hq : IsRoot r q) (n : ℕ) :
    BraidGroup n →* unitary (Lev (jonesBraiding hr hq).toData (n + 1)) :=
  braidRep (jonesBraiding hr hq) (jones_relation hr hq) n

/-- For `r = 10` the third power of the full twist on three strands has two eigenvalues at angle
`π / 5`. -/
theorem twist_ten {q : ℂ} (hq : IsRoot 10 q) :
    let B := jonesBraiding (by norm_num : 3 ≤ 10) hq
    (xc B ^ 6) ^ 3 ≠ (B.a ^ 6) ^ 3 ∧ ‖(B.a ^ 6) ^ 3 - (xc B ^ 6) ^ 3‖ < 1 := by
  intro B
  have h0 : q ≠ 0 := fun h0 => by
    have := norm_of_isRoot hq; rw [h0, norm_zero] at this; norm_num at this
  have hx : (xc B ^ 6) ^ 3 = 1 := by
    have h1 : xc B ^ 2 = 1 := by
      have := jones_relation (by norm_num : 3 ≤ 10) hq
      rw [xc, mul_pow, this]
      show -(q * -q⁻¹) = 1
      rw [mul_neg, neg_neg, mul_inv_cancel₀ h0]
    calc (xc B ^ 6) ^ 3 = (xc B ^ 2) ^ 9 := by ring
      _ = 1 := by rw [h1, one_pow]
  have hn : ‖(B.a ^ 6) ^ 3 - 1‖ = 2 * Real.sin (Real.pi / 10) := by
    obtain ⟨s, hs, h⟩ := hq
    have e : (B.a ^ 6) ^ 3 = Complex.exp (Complex.I * (s * (9 * Real.pi / 5) : ℝ)) := by
      calc (B.a ^ 6) ^ 3 = (q ^ 2) ^ 9 := by show (q ^ 6) ^ 3 = _; ring
        _ = _ := by rw [h, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
    have hp : 0 < Real.sin (Real.pi / 10) :=
      Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
    have h9 : Real.sin (9 * Real.pi / 10) = Real.sin (Real.pi / 10) := by
      rw [← Real.sin_pi_sub]; congr 1; ring
    rw [e, norm_exp_sub_one, Real.norm_eq_abs, abs_mul, abs_two]
    rcases hs with rfl | rfl
    · rw [show (1 * (9 * Real.pi / 5) / 2 : ℝ) = 9 * Real.pi / 10 by ring, h9, abs_of_pos hp]
    · rw [show (-1 * (9 * Real.pi / 5) / 2 : ℝ) = -(9 * Real.pi / 10) by ring, Real.sin_neg, abs_neg,
        h9, abs_of_pos hp]
  have h1 : Real.sin (Real.pi / 10) < 1 / 2 := by
    rw [← Real.sin_pi_div_six]
    exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [Real.pi_pos])
      (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have h2 : 0 < Real.sin (Real.pi / 10) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  rw [hx]
  refine ⟨fun e => ?_, by rw [hn]; linarith⟩
  rw [← e, sub_self, norm_zero] at hn; linarith

end Main

end QOU.PathTower
