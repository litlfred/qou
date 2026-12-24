import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 2 of 23: `fderiv_eq_dz_add_dzbar`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_eq_dz_add_dzbar
-/

open Complex

namespace Dolbeault

/-- **The type decomposition of `df`.** -/
theorem fderiv_eq_dz_add_dzbar (f : ℂ → ℂ) (z v : ℂ) :
    fderiv ℝ f z v = dz f z * v + dzbar f z * (starRingEnd ℂ) v :=
  rlinear_eq _ v

end Dolbeault
