import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergyCongrOfSepEq
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 22 of 25: `mobiusCrossingModel_pairLocal_of_sep_eq`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mobiusCrossingModel_pairLocal_of_sep_eq
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
open CrossingModelPairLocality
variable {M : Type*}

/-- **If the assemblies do not move the pair, the channel is pair-local.** -/
theorem mobiusCrossingModel_pairLocal_of_sep_eq (Lpair : LinkEmbedding M 4)
    (Ltriple : Fin 4 → LinkEmbedding M 4) (Lquad : LinkEmbedding M 4) (s : ℝ)
    (h3 : ∀ k i j t, (Ltriple k).sep i s j t = Lpair.sep i s j t)
    (h4 : ∀ i j t, Lquad.sep i s j t = Lpair.sep i s j t) :
    (mobiusCrossingModel Lpair Ltriple Lquad s).PairLocal :=
  ⟨fun i j k => innerPairEnergy_congr_of_sep_eq Lpair (Ltriple k) i j s (h3 k i j),
   fun i j => innerPairEnergy_congr_of_sep_eq Lpair Lquad i j s (h4 i j)⟩

end MobiusMutualChannel

end QOU
