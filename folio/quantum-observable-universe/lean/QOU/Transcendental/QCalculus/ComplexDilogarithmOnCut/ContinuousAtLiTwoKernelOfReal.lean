import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ContinuousAtArgStep

/-!
# `ComplexDilogarithmOnCut`, step 12 of 26: `continuousAt_liTwoKernel_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 continuousAt_liTwoKernel_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **The kernel is continuous at real `u`, on the cut**, provided only
`u ≠ 0` and `1 − x·u ≠ 0`. No `slitPlane` hypothesis. -/
theorem continuousAt_liTwoKernel_ofReal {x u : ℝ} (hu : u ≠ 0) (hxu : 1 - x * u ≠ 0) :
    ContinuousAt (liTwoKernel ((x : ℝ) : ℂ)) u := by
  have heq : (fun v : ℝ => Complex.log ((1 : ℂ) - ((x : ℝ) : ℂ) * (v : ℂ)))
      = fun v : ℝ => ((Real.log (1 - x * v) : ℝ) : ℂ)
          + ((if 1 - x * v < 0 then Real.pi else 0 : ℝ) : ℂ) * Complex.I := by
    funext v
    have hcast : (1 : ℂ) - ((x : ℝ) : ℂ) * (v : ℂ) = (((1 - x * v : ℝ)) : ℂ) := by
      push_cast; ring
    rw [hcast, log_ofReal_eq, arg_one_sub_mul_ofReal, Real.log_abs]
  have hlog : ContinuousAt
      (fun v : ℝ => Complex.log ((1 : ℂ) - ((x : ℝ) : ℂ) * (v : ℂ))) u := by
    rw [heq]
    refine ContinuousAt.add ?_ ?_
    · refine ContinuousAt.comp (g := fun r : ℝ => ((r : ℝ) : ℂ))
        (f := fun v : ℝ => Real.log (1 - x * v)) Complex.continuous_ofReal.continuousAt ?_
      exact ContinuousAt.comp (g := Real.log) (f := fun v : ℝ => 1 - x * v)
        (Real.continuousAt_log hxu) (by fun_prop)
    · refine ContinuousAt.mul ?_ continuousAt_const
      exact ContinuousAt.comp (g := fun r : ℝ => ((r : ℝ) : ℂ))
        (f := fun v : ℝ => if 1 - x * v < 0 then Real.pi else 0)
        Complex.continuous_ofReal.continuousAt (continuousAt_arg_step hxu)
  exact hlog.div Complex.continuous_ofReal.continuousAt (Complex.ofReal_ne_zero.mpr hu)

end QOU.MathlibExt
