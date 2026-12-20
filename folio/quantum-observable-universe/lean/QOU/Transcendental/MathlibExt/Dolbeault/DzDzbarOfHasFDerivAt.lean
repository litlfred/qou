import QOU.Transcendental.MathlibExt.Dolbeault.FderivEqDzAddDzbar
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 3 of 23: `dz_dzbar_of_hasFDerivAt`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dz_dzbar_of_hasFDerivAt
-/

open Complex

namespace Dolbeault

/-- The coefficients are determined by any real derivative. -/
theorem dz_dzbar_of_hasFDerivAt {f : ℂ → ℂ} {z : ℂ} {L : ℂ →L[ℝ] ℂ}
    (h : HasFDerivAt f L z) :
    dz f z = (L 1 - I * L I) / 2 ∧ dzbar f z = (L 1 + I * L I) / 2 := by
  simp [dz, dzbar, h.fderiv]

end Dolbeault
