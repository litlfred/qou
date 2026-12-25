import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CRogersLOneSubInvSubOfImPos

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `saddle_sum_cRogersL`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The orbit sum, from two pentagon instances and the four one-log
evaluations.**

    2·(L(c) + L(a) + L(b)) = 2π²/3 − (iπ/2)·(log A₃ − log B₃ + log b − log a)

With `b = conj a`, `B₃ = conj A₃` and `c` real, the bracket is `2i·(arg A₃ −
arg a)` and this reads `Σ L = π²/3 + (π/2)(arg A₃ − arg a)`. Route 61's
`saddle_clog_cube_of_roots` then supplies `arg A₃`, and Route 47's closed form
follows.

⚠ The two pentagon values are hypotheses here. They are theorems —
`pentagonSum_eq_pi_sq_div_two` — but stating them as inputs keeps this lemma pure
bookkeeping. -/
theorem saddle_sum_cRogersL {a b c A3 B3 : ℂ}
    (P1 : cRogersL c + cRogersL a + cRogersL A3 + cRogersL (1 - b⁻¹) + cRogersL A3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (P2 : cRogersL c + cRogersL b + cRogersL B3 + cRogersL (1 - a⁻¹) + cRogersL B3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (hA3 : 0 < A3.im) (hB3 : B3.im < 0) (ha : 0 < a.im) (hb : b.im < 0) :
    2 * (cRogersL c + cRogersL a + cRogersL b)
      = ((2 * Real.pi ^ 2 / 3 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2)
          * (Complex.log A3 - Complex.log B3 + Complex.log b - Complex.log a) := by
  have e1 := cRogersL_add_inv_of_im_pos hA3
  have e2 := cRogersL_add_inv_of_im_neg hB3
  have e3 := cRogersL_one_sub_inv_sub_of_im_neg hb
  have e4 := cRogersL_one_sub_inv_sub_of_im_pos ha
  push_cast at P1 P2 e1 e2 e3 e4 ⊢
  linear_combination P1 + P2 - e1 - e2 - e3 - e4

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
