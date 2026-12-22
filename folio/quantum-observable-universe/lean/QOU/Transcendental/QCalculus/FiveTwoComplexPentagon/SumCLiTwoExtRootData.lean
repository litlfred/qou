import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SumCLiTwoExtEval

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `SaddleRoots.sum_cLiTwoExt_root_data`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **Route 64's capstone, with every hypothesis discharged from the root data.**

    2·Σ Li₂ = 2π²/3 − (iπ/2)(log A₃ − log B₃ + log b − log a)
              − (2/3)·Σ log² + (2πi/3)·Σ εⱼ·log yⱼ

The pentagon values are `pentagon_upper` / `pentagon_lower`, the imaginary-part
conditions are `A3_im_pos` / `B3_im_neg`, and the three branch equations are
`branch_upper` / `branch_lower` / `branch_real` — all theorems about
`SaddleRoots`. **Nothing is assumed beyond the structure.**

⚠ The right side is still logarithms, not `−π²/6 − ½log²t + (2/3)(θ−π)²`. Turning
it into that needs `arg A₃ = (π − arg a)/3` (`saddle_clog_cube_of_roots`, proved
from root data) and `log a = −½log t + i·arg a` (`normSq_mul`, proved, plus the
argument). Those substitutions are not made here.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem SaddleRoots.sum_cLiTwoExt_root_data (S : SaddleRoots) :
    2 * (cLiTwoExt S.a + cLiTwoExt ((starRingEnd ℂ) S.a) + cLiTwoExt (S.t : ℂ))
      = ((2 * Real.pi ^ 2 / 3 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2)
          * (Complex.log S.A3 - Complex.log S.B3
              + Complex.log ((starRingEnd ℂ) S.a) - Complex.log S.a)
        - (2 / 3) * (Complex.log S.a ^ 2 + Complex.log ((starRingEnd ℂ) S.a) ^ 2
            + Complex.log (S.t : ℂ) ^ 2)
        + (2 * (Real.pi : ℂ) * Complex.I / 3)
          * ((1 : ℂ) * Complex.log S.a + (-1 : ℂ) * Complex.log ((starRingEnd ℂ) S.a)
              + (0 : ℂ) * Complex.log (S.t : ℂ)) := by
  refine sum_cLiTwoExt_eval S.pentagon_upper S.pentagon_lower S.A3_im_pos S.B3_im_neg
    S.him (by simpa using S.him) ?_ ?_ ?_
  · rw [S.branch_upper]; ring
  · rw [S.branch_lower]; ring
  · rw [S.branch_real]; ring

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
