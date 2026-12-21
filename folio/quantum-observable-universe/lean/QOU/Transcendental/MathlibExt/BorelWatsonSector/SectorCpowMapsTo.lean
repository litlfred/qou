import QOU.Transcendental.MathlibExt.BorelWatsonSector.ReCpowPosOfAbsArgLt
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# `BorelWatsonSector`, step 3 of 4: `sector_cpow_mapsTo`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sector_cpow_mapsTo
-/


namespace Borel

open Complex Set
open scoped Real


/-- The sector `{z ≠ 0 : |arg z| < π/(2t)}` is mapped by `z ↦ z^t` into the open
    right half-plane `{re > 0}` — the `MapsTo` form the Watson transport
    consumes. -/
theorem sector_cpow_mapsTo {t : ℝ} (ht : 0 < t) :
    MapsTo (fun z : ℂ => z ^ (t : ℂ))
      {z : ℂ | z ≠ 0 ∧ |z.arg| < Real.pi / (2 * t)} {z : ℂ | 0 < z.re} :=
  fun _ hz => re_cpow_pos_of_abs_arg_lt hz.1 ht hz.2


end Borel
