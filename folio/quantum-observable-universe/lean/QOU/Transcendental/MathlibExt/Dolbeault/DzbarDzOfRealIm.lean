import QOU.Transcendental.MathlibExt.Dolbeault.FderivFderivOfReal
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 23 of 23: `dzbar_dz_ofReal_im`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_dz_ofReal_im
-/

open Complex

namespace Dolbeault

/-- **`∂̄∂φ` is real** for a real-valued `C²` function (it is `Δφ/4`). -/
theorem dzbar_dz_ofReal_im {φ : ℂ → ℝ} {z : ℂ} (hφ : ContDiffAt ℝ 2 φ z) :
    (dzbar (dz (fun w => (φ w : ℂ))) z).im = 0 := by
  have hg : ContDiffAt ℝ 2 (fun w => (φ w : ℂ)) z := ofRealCLM.contDiff.contDiffAt.comp z hφ
  have hd2g : DifferentiableAt ℝ (fderiv ℝ (fun w => (φ w : ℂ))) z :=
    (hg.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hs : IsSymmSndFDerivAt ℝ φ z := hφ.isSymmSndFDerivAt (by simp)
  rw [dzbar_dz_eq hd2g, fderiv_fderiv_ofReal hφ, fderiv_fderiv_ofReal hφ,
    fderiv_fderiv_ofReal hφ, fderiv_fderiv_ofReal hφ, hs I 1]
  simp

end Dolbeault
