import QOU.Transcendental.Realisation.KestenNormRealisation
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Real.Archimedean
import QOU.Core.LawvereCut
import QOU.FluidDynamics.KestenFusionGap

/-!
# `KestenNormRealisation`, step 2 of 3: `halfLineNorm_eq_two`

Split from `QOU.Transcendental.Realisation.KestenNormRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 halfLineNorm_eq_two
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.KestenNormRealisation

open Finset QOU.Core.LawvereCut QOU.FluidDynamics.KestenFusionGap

section Real


/-- **The `ℓ²` norm of the half-line `A_∞` is `2`** (as the supremum of the Rayleigh
quotients). -/
theorem halfLineNorm_eq_two : halfLineNorm = 2 :=
  halfLineCut_eq_two halfLineNorm_located_contains.2


end Real
end QOU.Transcendental.Realisation.KestenNormRealisation
