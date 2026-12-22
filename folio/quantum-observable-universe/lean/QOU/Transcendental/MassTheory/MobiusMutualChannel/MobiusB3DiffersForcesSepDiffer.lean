import QOU.Transcendental.MassTheory.MobiusMutualChannel.MobiusB3NeZeroForcesMovedSep
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 25 of 25: `mobius_b3_differs_forces_sep_differ`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mobius_b3_differs_forces_sep_differ
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
open CrossingModelPairLocality
variable {M : Type*}

/-- **THE CHARGE-SIDE LOCALISATION.** Two instantiations whose `b₃` differ must
    differ in their pair or triple separations.

    Read with §9g: the many-body content and the charge-antisymmetric content of
    this channel are the same obligation — a derived geometry — not two. -/
theorem mobius_b3_differs_forces_sep_differ
    (Lpair Lpair' : LinkEmbedding M 4)
    (Ltriple Ltriple' : Fin 4 → LinkEmbedding M 4)
    (Lquad Lquad' : LinkEmbedding M 4) (s : ℝ) {i j k : Fin 4}
    (hne : (mobiusCrossingModel Lpair' Ltriple' Lquad' s).toBindingMap.b3 i j k
      ≠ (mobiusCrossingModel Lpair Ltriple Lquad s).toBindingMap.b3 i j k) :
    ¬ ((∀ i' j' t, Lpair'.sep i' s j' t = Lpair.sep i' s j' t) ∧
       (∀ k' i' j' t, (Ltriple' k').sep i' s j' t = (Ltriple k').sep i' s j' t)) := by
  /- **The channel's `b₃` depends only on the pair and triple separations.**

      Note `Lquad` is unconstrained: `BindingMap.b3` is built from `pair` and
      `triple` alone, so the four-component assembly does not enter. -/
  have mobius_b3_congr_of_sep_eq
      (Lpair Lpair' : LinkEmbedding M 4)
      (Ltriple Ltriple' : Fin 4 → LinkEmbedding M 4)
      (Lquad Lquad' : LinkEmbedding M 4) (s : ℝ) (i j k : Fin 4)
      (hp : ∀ i' j' t, Lpair'.sep i' s j' t = Lpair.sep i' s j' t)
      (ht : ∀ k' i' j' t, (Ltriple' k').sep i' s j' t = (Ltriple k').sep i' s j' t) :
      (mobiusCrossingModel Lpair' Ltriple' Lquad' s).toBindingMap.b3 i j k
        = (mobiusCrossingModel Lpair Ltriple Lquad s).toBindingMap.b3 i j k := by
    have e1 := innerPairEnergy_congr_of_sep_eq Lpair Lpair' i j s (hp i j)
    have e2 := innerPairEnergy_congr_of_sep_eq Lpair Lpair' i k s (hp i k)
    have e3 := innerPairEnergy_congr_of_sep_eq Lpair Lpair' j k s (hp j k)
    have t1 := innerPairEnergy_congr_of_sep_eq (Ltriple k) (Ltriple' k) i j s (ht k i j)
    have t2 := innerPairEnergy_congr_of_sep_eq (Ltriple j) (Ltriple' j) i k s (ht j i k)
    have t3 := innerPairEnergy_congr_of_sep_eq (Ltriple i) (Ltriple' i) j k s (ht i j k)
    simp only [PairwiseCumulantVanishing.BindingMap.b3,
      CrossingModel.toBindingMap, CrossingModel.tripleMutual, mobiusCrossingModel,
      e1, e2, e3, t1, t2, t3]
  rintro ⟨hp, ht⟩
  exact hne (mobius_b3_congr_of_sep_eq Lpair Lpair' Ltriple Ltriple' Lquad Lquad' s i j k hp ht)

end MobiusMutualChannel



end QOU
