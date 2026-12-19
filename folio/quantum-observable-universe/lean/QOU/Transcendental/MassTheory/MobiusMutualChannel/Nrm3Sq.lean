import QOU.Transcendental.MassTheory.MobiusMutualChannel.Nrm3Nonneg
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 12 of 25: `nrm3_sq`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nrm3_sq
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

theorem nrm3_sq (x₁ x₂ x₃ : ℝ) :
    nrm3 x₁ x₂ x₃ ^ 2 = x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 :=
  Real.sq_sqrt (by positivity)

/-! ### §9b  The Gauss integrand is dominated by the Möbius mutual integrand -/


end MobiusMutualChannel

end QOU
