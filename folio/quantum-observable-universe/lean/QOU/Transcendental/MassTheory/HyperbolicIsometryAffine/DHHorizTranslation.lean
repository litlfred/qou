import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine.DHDilation
import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# `HyperbolicIsometryAffine`, step 5 of 5: `dH_horizTranslation`

Split from `QOU.Transcendental.MassTheory.HyperbolicIsometryAffine` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_horizTranslation
-/


namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric


/-- **Horizontal translations preserve the hyperbolic distance.**  DERIVED via the
opposite translation as the mutual inverse: `(x + b) + (-b) = x`. -/
theorem dH_horizTranslation {b : E} (hb : b 2 = 0) (x y : E) :
    dH (x + b) (y + b) = dH x y := by
  refine dH_eq_of_leftInverse (horizTranslationIsom hb) (horizTranslationIsom (horiz_neg hb)) ?_ x y
  intro p
  show (p + b) + -b = p
  rw [add_neg_cancel_right]


end QOU.Archimedean
