import QOU.Transcendental.BraidsAndKnots.KZCorner.HasDerivAtConj
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 5 of 9: `hasDerivAt_comp_ofReal`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_comp_ofReal
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- Restriction of a complex derivative to the real line, for `R`-valued maps. -/
theorem hasDerivAt_comp_ofReal {e : ℂ → R} {e' : R} {t : ℝ} (h : HasDerivAt e e' t) :
    HasDerivAt (fun s : ℝ => e s) e' t := by
  have := (h.hasFDerivAt.restrictScalars ℝ).comp_hasDerivAt t
    (Complex.ofRealCLM.hasDerivAt (x := t))
  simpa [Function.comp_def] using this

end QOU.KZ.KZCorner
