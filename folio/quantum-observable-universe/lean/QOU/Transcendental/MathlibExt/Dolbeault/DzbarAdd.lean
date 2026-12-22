import QOU.Transcendental.MathlibExt.Dolbeault.DzAdd
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 12 of 23: `dzbar_add`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_add
-/

open Complex

namespace Dolbeault

theorem dzbar_add {f g : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z)
    (hg : DifferentiableAt ℝ g z) : dzbar (fun w => f w + g w) z = dzbar f z + dzbar g z := by
  simp only [dzbar, fderiv_fun_add hf hg, ContinuousLinearMap.add_apply]; ring

end Dolbeault
