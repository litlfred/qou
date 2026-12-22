import QOU.Transcendental.MathlibExt.Dolbeault.DzSub
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 10 of 23: `dzbar_sub`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_sub
-/

open Complex

namespace Dolbeault

theorem dzbar_sub {f g : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z)
    (hg : DifferentiableAt ℝ g z) : dzbar (fun w => f w - g w) z = dzbar f z - dzbar g z := by
  simp only [dzbar, fderiv_fun_sub hf hg, ContinuousLinearMap.sub_apply]; ring

end Dolbeault
