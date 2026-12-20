import QOU.Transcendental.BraidsAndKnots.KZCorner.OfRealMemBall
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 7 of 9: `analyticAt_inverse_mul`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 analyticAt_inverse_mul
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem analyticAt_inverse_mul {f g : ℂ → R} {z : ℂ} (hf : AnalyticAt ℂ f z)
    (hg : AnalyticAt ℂ g z) (hu : IsUnit (f z)) :
    AnalyticAt ℂ (fun w => Ring.inverse (f w) * g w) z := by
  obtain ⟨u, hu⟩ := hu
  have : AnalyticAt ℂ Ring.inverse (f z) := hu ▸ analyticAt_inverse u
  exact (this.comp hf).mul hg

end QOU.KZ.KZCorner
