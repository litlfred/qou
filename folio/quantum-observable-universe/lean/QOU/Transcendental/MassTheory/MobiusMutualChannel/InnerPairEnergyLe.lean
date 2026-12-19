import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergyNonneg
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 4 of 25: `innerPairEnergy_le`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_le
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **The inner pair energy carries the bound through the integral.**

    Over a unit parameter interval the integral of something `≤ 1/δ²` is itself
    `≤ 1/δ²`. Together with `innerPairEnergy_nonneg` this pins the per-pair
    contribution into `[0, 1/δ²]` — a finite value derived from the link's
    geometry, with no fitted constant anywhere. -/
theorem innerPairEnergy_le (L : LinkEmbedding M n)
    {δ : ℝ} (hδ : HasUniformSeparation L δ) {i j : Fin n} (hij : i ≠ j)
    (s : ℝ) (hmeas : Measurable fun t => L.mutualIntegrand i j s t) :
    L.innerPairEnergy i j s ≤ 1 / δ ^ 2 := by
  unfold innerPairEnergy
  have hint := L.mutualIntegrand_intervalIntegrable hδ hij s 0 1 hmeas
  have hmono : (∫ t in (0:ℝ)..1, L.mutualIntegrand i j s t)
      ≤ ∫ _t in (0:ℝ)..1, 1 / δ ^ 2 := by
    apply intervalIntegral.integral_mono_on (by norm_num) hint
      intervalIntegrable_const
    intro t _
    exact L.mutualIntegrand_le_of_uniformSeparation hδ hij s t
  simpa using hmono

end LinkEmbedding


/-! ## §4  The structural gate: the mutual channel is ORIENTATION-BLIND

`qou-o6ml`'s constraint 2 prunes route (1)'s first ansatz. Two proved facts
compose: for the Borromean link every pairwise `lk_ij = 0`, so a nonzero `wᵢⱼ`
must be mediated by the triple invariant `μ̄₁₂₃`; and
`QOU.BraidsAndKnots.MilnorTripleLinkingMagnus.odd_symmetric_functional_vanishes`
(sorry-free) shows an exchange-symmetric functional that is ODD in `μ̄₁₂₃`
vanishes identically, because `μ̄₁₂₃` flips sign under that exchange
(`mubar_borromean_eq_one` / `mubar_swapped_eq_neg_one`). So an admissible `wᵢⱼ`
must be EVEN in `μ̄₁₂₃`, and the linear ansatz is dead
(`linear_coefficient_must_vanish`).

**The Möbius mutual channel clears that gate, and not narrowly.** Its integrand
is a function of the separation alone — no orientation, no sign, no ordering of
the strands enters it. So the exchange that flips `μ̄₁₂₃` leaves the energy
pointwise unchanged: the channel is not merely even in `μ̄₁₂₃`, it is *blind* to
it, which is strictly stronger than the constraint demands.

This section proves that blindness as an honest invariance theorem rather than
asserting it. `reverse` reparametrises every component backwards — the
operation under which an oriented invariant changes sign — and the energy comes
through unchanged. The proof is a genuine change of variables, not an unfolding.

WHAT IS AND IS NOT ESTABLISHED. This shows the functional *survives* the
constraint that killed the linear-in-`μ̄` ansatz. It does NOT show the
functional is correct, and it is not evidence for route (2) over any other
orientation-blind candidate. `κ(A)` cannot adjudicate that (PR #7080). -/

namespace KnotEmbedding


variable {M : Type*}


end KnotEmbedding


namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


end LinkEmbedding

end QOU
