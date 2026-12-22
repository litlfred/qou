import QOU.Transcendental.MassTheory.MobiusMutualChannel.MobiusCrossingModelPairLocalOfSepEq
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 23 of 25: `mobius_b3_eq_zero_of_sep_eq`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mobius_b3_eq_zero_of_sep_eq
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
open CrossingModelPairLocality
variable {M : Type*}

/-- **Hence the channel's 3-body cumulant vanishes identically** when the
    assemblies leave the separations alone. Composing the above with the
    corpus's `b3_eq_zero_of_pairLocal`. -/
theorem mobius_b3_eq_zero_of_sep_eq (Lpair : LinkEmbedding M 4)
    (Ltriple : Fin 4 → LinkEmbedding M 4) (Lquad : LinkEmbedding M 4) (s : ℝ)
    (h3 : ∀ k i j t, (Ltriple k).sep i s j t = Lpair.sep i s j t)
    (h4 : ∀ i j t, Lquad.sep i s j t = Lpair.sep i s j t) (i j k : Fin 4) :
    (mobiusCrossingModel Lpair Ltriple Lquad s).toBindingMap.b3 i j k = 0 :=
  b3_eq_zero_of_pairLocal
    (mobiusCrossingModel_pairLocal_of_sep_eq Lpair Ltriple Lquad s h3 h4) i j k

end MobiusMutualChannel

end QOU
