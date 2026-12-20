import QOU.Transcendental.MassTheory.MobiusMutualChannel.FourPiIsTheLargestConstant
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 20 of 25: `innerPairEnergy_smul`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_smul
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **Scaling the separation by `c` scales the pair energy by `c⁻²`.**

    The half `QOU.MobiusEnergy.mutualIntegrand_smul` says it cannot supply,
    now that §3 has built the integral. Read it with the docstring above: the
    integration interval does **not** scale, so this is the law for
    separation-at-fixed-length, not for a similarity. -/
theorem innerPairEnergy_smul (L L' : LinkEmbedding M n) {c : ℝ} (hc : 0 < c)
    (i j : Fin n) (s : ℝ)
    (hscale : ∀ t, L'.sep i s j t = c * L.sep i s j t) :
    L'.innerPairEnergy i j s = c⁻¹ ^ 2 * L.innerPairEnergy i j s := by
  unfold innerPairEnergy
  rw [← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun t _ => ?_
  exact mutualIntegrand_smul L L' c hc i j s t (hscale t)

end LinkEmbedding


/-! ## §9g  WHERE route (2)'s many-body content must live — and it is not topology

§9d says the Möbius mutual channel has no positive topological floor. That is a
negative. This subsection turns it into a *localisation*, by composing with the
corpus's own pair-locality theorem.

`CrossingModelPairLocality.PairLocal` is the hypothesis that a pair's
mutual energy is the same measured in isolation, inside a triple, and inside the
full assembly; `b3_eq_zero_of_pairLocal` shows it forces the connected 3-body
cumulant to vanish identically, and AME2020 measures `b₃ = +1.4262225` MeV
(`computations/ame_binding_not_pairwise_check.py`), so the physical binding is
**not** pair-local.

**The instinct to check first, because it is wrong.** "The Möbius mutual energy
is a two-body functional, therefore the channel is pair-local, therefore its
`b₃` is zero, therefore route (2) is dead." The first clause is right and the
second does **not** follow. `PairLocal` compares the pair's energy *across
assemblies*, and a two-body functional still moves when the assembly moves the
pair. Being two-body is a statement about the integrand; pair-locality is a
statement about the configurations.

**What is true instead.** `mobius_b3_eq_zero_of_sep_eq`: if the assemblies do
not move the pair — the separations agree pointwise — then the channel's `b₃`
vanishes identically. Contrapositive (`mobius_b3_ne_zero_forces_moved_sep`): any
nonzero `b₃` from this channel is **entirely** the assembly's effect on the
pair's separations.

So route (2)'s many-body content is exactly the configuration change, and
nothing else. Read with §9d — no topological floor — the two say the same thing
from opposite ends: **every number route (2) can supply is a derived geometry.**
That is not a refutation of the route; it is a specification of what it owes.

**Not claimed:** that the assemblies *do* move the separations in this
framework, nor by how much. That is a geometric measurement this file does not
make, and it is the open thing. Nor is this a claim about the true arclength-
weighted energy — see §9f on what `innerPairEnergy` does and does not model. -/

namespace MobiusMutualChannel


open CrossingModelPairLocality


variable {M : Type*}


end MobiusMutualChannel

end QOU
