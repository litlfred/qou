import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.LogNormMul

/-!
# `BlochWignerFiveTermInstance`, step 15 of 24: `log_norm_div`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 log_norm_div
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem log_norm_div {a b : ℂ} (ha : a ≠ 0) (hb : b ≠ 0) :
    Real.log ‖a / b‖ = Real.log ‖a‖ - Real.log ‖b‖ := by
  rw [norm_div, Real.log_div (norm_ne_zero_iff.2 ha) (norm_ne_zero_iff.2 hb)]

end QOU.Archimedean.FiveTermProof
