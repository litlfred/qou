import QOU.Transcendental.MassTheory.NZVolumeCritical.LogModulusGluing

/-!
# `NZVolumeCritical`, step 4 of 13: `exp_shapeExp`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 exp_shapeExp
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

open Complex in
theorem exp_shapeExp {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a + b < π) :
    cexp (shapeExp a b) =
      ((Real.sin b / Real.sin (a + b) : ℝ) : ℂ) * (Real.cos a + Real.sin a * I) := by
  have sb := Real.sin_pos_of_pos_of_lt_pi hb (by linarith)
  have sab := Real.sin_pos_of_pos_of_lt_pi (by linarith) hab
  rw [shapeExp, Complex.exp_add, ← Complex.ofReal_exp, Real.exp_sub, Real.exp_log sb,
    Real.exp_log sab, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]

end
end QOU.Archimedean.NZVolumeCritical
