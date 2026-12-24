import QOU.Transcendental.Zeta.KowalskiFamilyLimit

/-!
# Kowalski's theorem for families of genus `g ≥ 2`, with no supersingular hypothesis

Archimedean step: T2 `proportion_dependent_tendsto_zero_of_two_le` (the stage-by-stage count
`QOU.Core.KowalskiWeylIndependence.card_hasRelation_le_of_two_le` passed to the limit of
proportions).

`proportion_dependent_tendsto_zero` (in `KowalskiFamilyLimit`) carries a hypothesis that the
supersingular-type proportion tends to `0`. For `g ≥ 2` that hypothesis is a consequence of
full Weyl action: `QOU.Core.KowalskiWeylIndependence.not_supersingularType` shows that a member
whose root ring is a domain, whose `2g` roots are distinct and on which the flip at one pair
and the transposition of two pairs act, has no `βᵢ` a root of unity. (Over `ℚ` this is the
fact that a root-of-unity `βᵢ` puts the roots in the abelian field `ℚ(√q, ζ_N)`, while
`W(C_g)` is not abelian for `g ≥ 2`; Kowalski 2008, §2.) So the only cited input left is
`KowalskiGenericWeyl`. For `g = 1` the hypothesis is genuinely needed (`T² + q`).

Sorry-free. No measured value enters.
-/

namespace QOU.Transcendental.Zeta.KowalskiWeylAngles

open QOU.Core.KowalskiWeylIndependence Filter Topology

variable {g : ℕ} (F : FrobeniusFamily g)

/-- **Kowalski's theorem for `g ≥ 2`, as an implication from the cited input alone.** If every
member's root ring is a domain with `2g` distinct roots, no `q t` is a root of unity, and the
proportion of members without full Weyl action tends to `0` (`KowalskiGenericWeyl`), then the
proportion of members with a nontrivial multiplicative relation among their `βⱼ`
(equivalently, a `ℚ`-linear relation among `1, θ₁/π, …, θ_g/π`) tends to `0`. -/
theorem proportion_dependent_tendsto_zero_of_two_le
    [DecidablePred (fun t => ¬ FullWeyl F t)] [DecidablePred (HasRelation F)]
    [KowalskiGenericWeyl F] (hg : 2 ≤ g) (hdom : ∀ t, IsDomain (F.R t))
    (hd : ∀ t, RootsDistinct (F.q t) (F.α t)) (hq : ∀ t, ¬ IsOfFinOrder (F.q t)) :
    Tendsto (proportion F (HasRelation F)) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (KowalskiGenericWeyl.not_fullWeyl (F := F))
    (fun m => by unfold proportion; positivity) (fun m => ?_)
  unfold proportion
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact Nat.cast_le.mpr (by convert card_hasRelation_le_of_two_le F hg hdom hd hq m)

end QOU.Transcendental.Zeta.KowalskiWeylAngles
