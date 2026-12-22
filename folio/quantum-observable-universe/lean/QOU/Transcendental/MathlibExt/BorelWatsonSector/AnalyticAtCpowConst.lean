import QOU.Transcendental.MathlibExt.BorelWatsonSector.SectorCpowMapsTo
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# `BorelWatsonSector`, step 4 of 4: `analyticAt_cpow_const`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 analyticAt_cpow_const
-/


namespace Borel

open Complex Set
open scoped Real


/-- **Holomorphy of the fractional power** `z ↦ z^t` on the slit plane
    (`ℂ ∖ ℝ_{≤0}`), which contains every sector of opening `< 2π` about the
    positive axis. A direct instance of `AnalyticAt.cpow` (`z^t = exp(t log z)`,
    `log` analytic off the slit). The second geometric ingredient of the Watson
    carrier, alongside `sector_cpow_mapsTo`. -/
theorem analyticAt_cpow_const {t : ℝ} {z : ℂ} (hz : z ∈ slitPlane) :
    AnalyticAt ℂ (fun w : ℂ => w ^ (t : ℂ)) z :=
  analyticAt_id.cpow analyticAt_const hz


end Borel
