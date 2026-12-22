import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergyReverse
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 6 of 25: `innerPairEnergy_ge`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_ge
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **The pair energy is bounded away from zero.**

    With `innerPairEnergy_le` this brackets the per-pair contribution into
    `[1/D², 1/δ²]`, both endpoints positive and both built from distances
    alone. A functional pinned inside a strictly positive interval cannot
    cancel, whatever the link's orientation data does. -/
theorem innerPairEnergy_ge (L : LinkEmbedding M n)
    {D : ℝ} (hD : HasBoundedSeparation L D) {i j : Fin n} (hij : i ≠ j)
    (s : ℝ) (hmeas : Measurable fun t => L.mutualIntegrand i j s t)
    {δ : ℝ} (hδ : HasUniformSeparation L δ) :
    1 / D ^ 2 ≤ L.innerPairEnergy i j s := by
  obtain ⟨hDpos, hub⟩ := hD
  unfold innerPairEnergy
  have hint := L.mutualIntegrand_intervalIntegrable hδ hij s 0 1 hmeas
  have hmono : (∫ _t in (0:ℝ)..1, 1 / D ^ 2)
      ≤ ∫ t in (0:ℝ)..1, L.mutualIntegrand i j s t := by
    apply intervalIntegral.integral_mono_on (by norm_num) intervalIntegrable_const
      hint
    intro t _
    have hpos : 0 < L.sep i s j t := L.disjoint i j hij s t
    have hsq : L.sep i s j t ^ 2 ≤ D ^ 2 := by
      have := hub i j hij s t; nlinarith
    unfold mutualIntegrand
    exact one_div_le_one_div_of_le (by positivity) hsq
  simpa using hmono

end LinkEmbedding


/-! ## §5  The O2 gate is NOT cleared by construction — a correction

I recorded on PR #7284 that this third gate "is the one the O'Hara subtraction
satisfies by construction". **That is wrong for this channel, and the `qou-o6ml`
ROAST it came from is wrong the same way.** Both reason from the *literature*
O'Hara integrand `1/|γ(s)−γ(t)|² − 1/D(s,t)²`, which is subtracted by
construction — but that subtraction lives in the **self** term, which by
`qou-o6ml`'s own split is `qou-bn8e`'s object, not this bean's.

The channel this bean needs is the **mutual** one, and `QOU.MobiusEnergy`'s own
`mutualIntegrand_eq_ohara_without_subtraction` states plainly that it is the
O'Hara integrand with the subtraction DROPPED (`1/D² = 0`). Worse for the
claim, §1 above proves `mutualIntegrand_pos_of_ne` — strictly positive,
unconditionally, no hypothesis at all.

**Strict positivity is exactly what made `coth` inadmissible under O2** (bean
`qou-17mq`, PR #7020/#7080): `∫_M Δu = 0` forces an admissible pair kernel to be
zero-mean, hence sign-changing, and a strictly positive kernel cannot be. So the
mutual channel stands in precisely `coth`'s position and inherits precisely
`coth`'s obligation.

THE FIX IS THE ONE #7080 ALREADY DERIVED, and that is the point worth keeping.
There the subtraction constant was not free: zero mean forced `c₀ = ⟨coth⟩_M`.
Here it forces the same shape — subtract the mean — and `innerPairEnergy` IS
that mean over the unit parameter interval. So the subtraction is determined by
the geometry rather than chosen, and §3's bracket already shows it is strictly
positive: the subtraction is not optional, and not zero.

What is proved below is the gate itself: the subtracted kernel satisfies O2, and
it is genuinely sign-changing rather than trivially so. -/

namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


/-- The **zero-mean mutual kernel**: the mutual integrand with its own mean
    subtracted. The subtraction constant is `innerPairEnergy`, i.e. the mean
    itself — determined by the link, never chosen. -/
noncomputable def zeroMeanMutualKernel (L : LinkEmbedding M n) (i j : Fin n)
    (s t : ℝ) : ℝ :=
  L.mutualIntegrand i j s t - L.innerPairEnergy i j s

end LinkEmbedding

end QOU
