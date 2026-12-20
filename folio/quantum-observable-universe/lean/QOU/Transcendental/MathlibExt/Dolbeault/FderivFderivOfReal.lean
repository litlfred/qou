import QOU.Transcendental.MathlibExt.Dolbeault.DzbarOfReal
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 22 of 23: `fderiv_fderiv_ofReal`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_fderiv_ofReal
-/

open Complex

namespace Dolbeault

/-- The second derivative of a real-valued function, read in `ℂ`. -/
theorem fderiv_fderiv_ofReal {φ : ℂ → ℝ} {z : ℂ} (hφ : ContDiffAt ℝ 2 φ z) (u v : ℂ) :
    fderiv ℝ (fderiv ℝ (fun w => (φ w : ℂ))) z u v = (fderiv ℝ (fderiv ℝ φ) z u v : ℂ) := by
  have hdφ : ∀ᶠ w in nhds z, DifferentiableAt ℝ φ w :=
    (hφ.eventually (by simp)).mono fun w hw => hw.differentiableAt (by norm_num)
  have hev : (fun w => fderiv ℝ (fun w => (φ w : ℂ)) w v) =ᶠ[nhds z]
      fun w => ((fderiv ℝ φ w v : ℝ) : ℂ) := hdφ.mono fun w hw => by
    dsimp only
    rw [show (fun w => (φ w : ℂ)) = ofRealCLM ∘ φ from rfl,
      (ofRealCLM.hasFDerivAt.comp w hw.hasFDerivAt).fderiv]; rfl
  have hd2φ : DifferentiableAt ℝ (fderiv ℝ φ) z :=
    (hφ.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hg : ContDiffAt ℝ 2 (fun w => (φ w : ℂ)) z := ofRealCLM.contDiff.contDiffAt.comp z hφ
  have hd2g : DifferentiableAt ℝ (fderiv ℝ (fun w => (φ w : ℂ))) z :=
    (hg.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have A := ofRealCLM.hasFDerivAt.comp z (hasFDerivAt_fderiv_apply hd2φ v)
  have B := hasFDerivAt_fderiv_apply hd2g v
  have h := B.unique (A.congr_of_eventuallyEq hev)
  have := congrArg (fun L => L u) h
  simpa using this

end Dolbeault
