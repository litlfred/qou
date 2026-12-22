import QOU.Transcendental.MassTheory.NZVolumeCritical.ExpShapeExp'

/-!
# `NZVolumeCritical`, step 6 of 13: `im_exp_shapeExp_pos`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 im_exp_shapeExp_pos
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

open Complex in
theorem im_exp_shapeExp_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a + b < π) :
    0 < (cexp (shapeExp a b)).im := by
  have sa := Real.sin_pos_of_pos_of_lt_pi ha (by linarith)
  have sb := Real.sin_pos_of_pos_of_lt_pi hb (by linarith)
  have sab := Real.sin_pos_of_pos_of_lt_pi (by linarith) hab
  rw [exp_shapeExp ha hb hab]
  have e : (((Real.sin b / Real.sin (a + b) : ℝ) : ℂ) * (Real.cos a + Real.sin a * I)).im =
      Real.sin b / Real.sin (a + b) * Real.sin a := by
    simp only [Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]; ring
  rw [e]; positivity

end
end QOU.Archimedean.NZVolumeCritical
