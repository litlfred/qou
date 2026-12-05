import QOU.Core.KowalskiWeylIndependence
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Order.Field

/-!
# Kowalski's theorem for families, as an implication from the cited inputs

Archimedean step: T2 `proportion_dependent_tendsto_zero` (the stage-by-stage count
`QOU.Core.KowalskiWeylIndependence.card_hasRelation_le` passed to the limit of proportions).

## What is cited, not formalised

`KowalskiGenericWeyl` packages the composition of three deep inputs, none of which is
available in Mathlib:

* **Katz–Sarnak** (1999): the geometric monodromy of `H¹` of the universal curve over a
  suitable family is `Sp_{2g}` (via Deligne's Weil II and étale cohomology).
* **Chebotarev density for function fields** (with Deligne's equidistribution), and
  Chavdarov (1997): the Galois group of `L(T)` is `W(C_g)` for most members.
* **The large sieve** (Kowalski 2006, 2008): a quantitative version, giving the proportion
  bound used here.

Each would be an opaque `Prop` if stated separately in Lean (there is no étale cohomology
here to make them mean anything), so they are cited in this docstring and in the
bibliography (`katz-sarnak1999`, `chavdarov1997`, `kowalski2008`) and only their joint
consequence is a hypothesis. The Mathlib gap is tracked as bean `qou-wl2x`.

The predicates come with decision procedures (`DecidablePred`), so each proportion is a ratio
of two counts from finite data; no choice is used.

Sorry-free. No measured value enters.
-/

namespace QOU.Transcendental.Zeta.KowalskiWeylAngles

open QOU.Core.KowalskiWeylIndependence Filter Topology

variable {g : ℕ} (F : FrobeniusFamily g)

/-- The proportion of `sample m` satisfying `P`. The predicate comes with a decision
procedure (`DecidablePred P`), so the proportion is a ratio of two counts computed from
finite data; no choice is used. -/
noncomputable def proportion (P : F.Param → Prop) [DecidablePred P] (m : ℕ) : ℝ :=
  (((F.sample m).filter P).card : ℝ) / (F.sample m).card

/-- **Cited (Kowalski 2008, from Katz–Sarnak 1999, Chavdarov 1997 and the large sieve).**
For the `L`-polynomials of a family of curves of genus `g` with symplectic monodromy, the
proportion of members whose Galois group is not all of `W(C_g)` tends to `0`. No instance is
given here: the inputs need étale cohomology. -/
class KowalskiGenericWeyl [DecidablePred (fun t => ¬ FullWeyl F t)] : Prop where
  not_fullWeyl : Tendsto (proportion F (fun t => ¬ FullWeyl F t)) atTop (𝓝 0)

/-- **Kowalski's theorem, as an implication.** If the proportion of members without full
Weyl action tends to `0` (`KowalskiGenericWeyl`), the proportion of supersingular-type members
tends to `0`, and no `q t` is a root of unity, then the proportion of members with a
nontrivial multiplicative relation among their `βⱼ` (equivalently, a `ℚ`-linear relation
among `1, θ₁/π, …, θ_g/π`) tends to `0`. -/
theorem proportion_dependent_tendsto_zero [DecidableEq F.Param] [DecidablePred (fun t => ¬ FullWeyl F t)]
    [DecidablePred (SupersingularType F)] [DecidablePred (HasRelation F)] [KowalskiGenericWeyl F]
    (hss : Tendsto (proportion F (SupersingularType F)) atTop (𝓝 0))
    (hq : ∀ t, ¬ IsOfFinOrder (F.q t)) :
    Tendsto (proportion F (HasRelation F)) atTop (𝓝 0) := by
  have hsum := (KowalskiGenericWeyl.not_fullWeyl (F := F)).add hss
  rw [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hsum
    (fun m => by unfold proportion; positivity) (fun m => ?_)
  unfold proportion
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  have hle := (Nat.cast_le (α := ℝ)).mpr (card_hasRelation_le F hq m)
  push_cast at hle
  exact hle

end QOU.Transcendental.Zeta.KowalskiWeylAngles
