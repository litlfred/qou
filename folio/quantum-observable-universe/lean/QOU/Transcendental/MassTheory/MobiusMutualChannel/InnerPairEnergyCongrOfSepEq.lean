import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergySmul
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 21 of 25: `innerPairEnergy_congr_of_sep_eq`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_congr_of_sep_eq
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
open CrossingModelPairLocality
variable {M : Type*}

/-- **The pair energy depends on the pair's separations and nothing else.**

    The per-`(i, j, s)` form of `mutualIntegrand_depends_only_on_sep`, which is
    what the pair-locality comparison actually needs: two *different* links
    agreeing on one pair's separations agree on that pair's energy. -/
theorem innerPairEnergy_congr_of_sep_eq {n : ℕ} (L L' : LinkEmbedding M n)
    (i j : Fin n) (s : ℝ) (h : ∀ t, L'.sep i s j t = L.sep i s j t) :
    L'.innerPairEnergy i j s = L.innerPairEnergy i j s := by
  unfold LinkEmbedding.innerPairEnergy
  refine intervalIntegral.integral_congr fun t _ => ?_
  unfold LinkEmbedding.mutualIntegrand
  rw [h t]

/-- The crossing model the Möbius mutual channel induces, given one link
    embedding per assembly: the isolated pair, the triple containing `k`, and
    the full four-component assembly. -/
noncomputable def mobiusCrossingModel (Lpair : LinkEmbedding M 4)
    (Ltriple : Fin 4 → LinkEmbedding M 4) (Lquad : LinkEmbedding M 4) (s : ℝ) :
    CrossingModel ℝ where
  w2 := fun i j => Lpair.innerPairEnergy i j s
  w3 := fun i j k => (Ltriple k).innerPairEnergy i j s
  w4 := fun i j => Lquad.innerPairEnergy i j s

end MobiusMutualChannel

end QOU
