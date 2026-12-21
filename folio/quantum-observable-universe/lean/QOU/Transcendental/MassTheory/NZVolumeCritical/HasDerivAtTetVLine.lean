import QOU.Transcendental.MassTheory.NZVolumeCritical.HasDerivAtAffine

/-!
# `NZVolumeCritical`, step 2 of 13: `hasDerivAt_tetV_line`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_tetV_line
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem hasDerivAt_tetV_line {a b u v : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a + b < π) :
    HasDerivAt (fun t => tetV (a + t * u) (b + t * v))
      (-(u * (Real.log (Real.sin a) - Real.log (Real.sin (a + b))) +
        v * (Real.log (Real.sin b) - Real.log (Real.sin (a + b))))) 0 := by
  have sa : Real.sin a ≠ 0 := (Real.sin_pos_of_pos_of_lt_pi ha (by linarith)).ne'
  have sb : Real.sin b ≠ 0 := (Real.sin_pos_of_pos_of_lt_pi hb (by linarith)).ne'
  have sab : Real.sin (a + b) ≠ 0 :=
    (Real.sin_pos_of_pos_of_lt_pi (by linarith) hab).ne'
  have h1 := HasDerivAt.comp_of_eq 0 (hasDerivAt_Lob ha (by linarith)) (hasDerivAt_affine a u) (by simp)
  have h2 := HasDerivAt.comp_of_eq 0 (hasDerivAt_Lob hb (by linarith)) (hasDerivAt_affine b v) (by simp)
  have h3 := HasDerivAt.comp_of_eq 0 (hasDerivAt_Lob (t := a + b) (by linarith) hab)
    ((hasDerivAt_affine a u).add (hasDerivAt_affine b v)) (by simp)
  have h := (h1.add h2).sub h3
  have hf : (fun t => tetV (a + t * u) (b + t * v)) =
      ((Lob ∘ fun t => a + t * u) + (Lob ∘ fun t => b + t * v)) -
        (Lob ∘ ((fun t => a + t * u) + fun t => b + t * v)) := by
    funext t; simp [tetV]
  rw [hf]
  convert h using 1
  rw [Real.log_mul two_ne_zero sa, Real.log_mul two_ne_zero sb, Real.log_mul two_ne_zero sab]
  ring

end
end QOU.Archimedean.NZVolumeCritical
