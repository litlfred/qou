import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SumCLiTwoExtRootData

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `SaddleRoots.sum_cLiTwoExt_closed`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The sum rule's stated form, from the root data.**

    Σ Li₂ = −π²/6 − ½·log²t + (2/3)·(arg a − π)²

Every logarithm in Route 68's capstone has been evaluated: `log a`, `log b` from
the modulus relation `‖a‖²·t = 1`, and `log A₃`, `log B₃` from Route 61's angle
identity. What is left is `π²`, `log t` and `arg a`.

This is the sum rule's **shape**, reached from `SaddleRoots` — a structure whose
fields are facts about the cubic. On its own it would say nothing about the
actual 5₂ saddle sum `A`; that needs `SaddleRoots` to be inhabited by the actual
roots, which `SaddleRoots.ofRealRoot` and `instance : Nonempty SaddleRoots`
establish (below, from the intermediate value theorem and an explicit square
root). `fiveTwo_saddle_sum_rule` is this theorem with that instance supplied.

**The 5₂ sum rule is PROVED**:
`QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem SaddleRoots.sum_cLiTwoExt_closed (S : SaddleRoots) :
    2 * (cLiTwoExt S.a + cLiTwoExt ((starRingEnd ℂ) S.a) + cLiTwoExt (S.t : ℂ))
      = ((2 * (-(Real.pi ^ 2 / 6) - Real.log S.t ^ 2 / 2
          + (2 / 3) * (S.a.arg - Real.pi) ^ 2) : ℝ) : ℂ) := by
  have h := S.sum_cLiTwoExt_root_data
  rw [S.log_A3, S.log_B3, S.log_a, S.log_conj_a, S.log_t] at h
  rw [h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (-((Real.pi : ℂ) ^ 2) / 3 + (8 / 3) * (Real.pi : ℂ) * (S.a.arg : ℂ)
    - (4 / 3) * (S.a.arg : ℂ) ^ 2) * hI

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
