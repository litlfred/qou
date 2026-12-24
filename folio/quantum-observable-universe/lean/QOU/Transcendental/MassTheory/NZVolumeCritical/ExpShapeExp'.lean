import QOU.Transcendental.MassTheory.NZVolumeCritical.ExpShapeExp

/-!
# `NZVolumeCritical`, step 5 of 13: `exp_shapeExp'`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 exp_shapeExp'
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

open Complex in
theorem exp_shapeExp' {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a + b < π) :
    cexp (shapeExp' a b) = 1 - cexp (shapeExp a b) := by
  have sa := Real.sin_pos_of_pos_of_lt_pi ha (by linarith)
  have sab := Real.sin_pos_of_pos_of_lt_pi (by linarith) hab
  rw [exp_shapeExp ha hb hab, shapeExp', sub_eq_add_neg, Complex.exp_add, ← Complex.ofReal_exp,
    Real.exp_sub, Real.exp_log sa, Real.exp_log sab, ← neg_mul, ← Complex.ofReal_neg,
    Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [Real.cos_neg, Real.sin_neg]
  apply Complex.ext <;> simp only [Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im] <;> field_simp <;> rw [Real.sin_add] <;> ring

end
end QOU.Archimedean.NZVolumeCritical
