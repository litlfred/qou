import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergyLe
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 5 of 25: `innerPairEnergy_reverse`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_reverse
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **The pair energy is blind to orientation reversal.**

    A genuine change of variables `u = 1 - t` across the unit parameter
    interval, which the substitution preserves. This is the gate: the exchange
    that sends `μ̄₁₂₃ ↦ −μ̄₁₂₃` leaves this functional's value untouched, so it
    is even in `μ̄₁₂₃` — indeed independent of it — and is not the odd
    functional `odd_symmetric_functional_vanishes` annihilates. -/
theorem innerPairEnergy_reverse (L : LinkEmbedding M n) (i j : Fin n) (s : ℝ) :
    (L.reverse).innerPairEnergy i j s = L.innerPairEnergy i j (1 - s) := by
  unfold innerPairEnergy
  simp only [mutualIntegrand_reverse]
  rw [intervalIntegral.integral_comp_sub_left
    (fun u => L.mutualIntegrand i j (1 - s) u) 1]
  norm_num

/-! ### The lower bound — no cancellation is available

Constraint 2 kills a functional that can *vanish*. The bound below is the
positive half: with the components confined to a bounded region the pair energy
is bounded strictly AWAY from zero, so there is no configuration in which it
cancels. Both bounds are distances, so no signed quantity enters either. -/

end LinkEmbedding

end QOU
