import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableArgStep

/-!
# `ComplexDilogarithmOnCut`, step 7 of 26: `intervalIntegrable_clog_one_sub_mul`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 intervalIntegrable_clog_one_sub_mul
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **`t ↦ Complex.log (1 − x·t)` is interval-integrable on any interval**, for
real `x` — across the cut, singularity and branch jump included. -/
theorem intervalIntegrable_clog_one_sub_mul (x a b : ℝ) :
    IntervalIntegrable (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)))
      MeasureTheory.volume a b := by
  have hsplit : (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)))
      = fun t : ℝ => ((Real.log (1 - x * t) : ℝ) : ℂ)
          + ((if 1 - x * t < 0 then Real.pi else 0 : ℝ) : ℂ) * Complex.I := by
    funext t
    have hcast : (1 : ℂ) - (x : ℂ) * (t : ℂ) = (((1 - x * t : ℝ)) : ℂ) := by
      push_cast; ring
    rw [hcast, log_ofReal_eq, arg_one_sub_mul_ofReal, Real.log_abs]
  rw [hsplit]
  refine IntervalIntegrable.add ?_ ?_
  · -- `IntervalIntegrable` is a conjunction of `IntegrableOn`, and
    -- `Integrable.ofReal` lifts each half from ℝ to ℂ
    obtain ⟨h1, h2⟩ := intervalIntegrable_real_log_one_sub_mul x a b
    exact ⟨h1.ofReal, h2.ofReal⟩
  · have hstep : IntervalIntegrable
        (fun t : ℝ => ((if 1 - x * t < 0 then Real.pi else 0 : ℝ) : ℂ))
        MeasureTheory.volume a b := by
      obtain ⟨h1, h2⟩ := intervalIntegrable_arg_step x a b
      exact ⟨h1.ofReal, h2.ofReal⟩
    exact hstep.mul_const _

/-! ## The `1/t` assembly: the second, removable singularity -/

end QOU.MathlibExt
