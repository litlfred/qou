import QOU.Transcendental.MathlibExt.Dolbeault.DzbarCompHolo
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 9 of 23: `dz_sub`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dz_sub
-/

open Complex

namespace Dolbeault

theorem dz_sub {f g : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z) (hg : DifferentiableAt ℝ g z) :
    dz (fun w => f w - g w) z = dz f z - dz g z := by
  simp only [dz, fderiv_fun_sub hf hg, ContinuousLinearMap.sub_apply]; ring

end Dolbeault
