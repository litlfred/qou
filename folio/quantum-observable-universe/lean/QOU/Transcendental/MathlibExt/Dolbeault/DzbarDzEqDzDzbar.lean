import QOU.Transcendental.MathlibExt.Dolbeault.DzDzbarEq
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 20 of 23: `dzbar_dz_eq_dz_dzbar`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_dz_eq_dz_dzbar
-/

open Complex

namespace Dolbeault

/-- **`∂̄∂ = ∂∂̄`** on functions that are `C²` near `z`. -/
theorem dzbar_dz_eq_dz_dzbar {f : ℂ → ℂ} {z : ℂ} (hf : ContDiffAt ℝ 2 f z) :
    dzbar (dz f) z = dz (dzbar f) z := by
  have hs : IsSymmSndFDerivAt ℝ f z := hf.isSymmSndFDerivAt (by simp)
  have hd : DifferentiableAt ℝ (fderiv ℝ f) z :=
    (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  rw [dzbar_dz_eq hd, dz_dzbar_eq hd, hs I 1]
  ring

end Dolbeault
