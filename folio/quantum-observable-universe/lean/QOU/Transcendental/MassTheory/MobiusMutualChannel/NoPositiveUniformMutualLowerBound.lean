import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergySeparatedLinkSmall
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 17 of 25: `no_positive_uniform_mutual_lower_bound`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_positive_uniform_mutual_lower_bound
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **No positive constant lower-bounds the mutual pair energy.**

    So the Möbius mutual channel carries no universal positive floor, and in
    particular no topological invariant can bound it below by a positive
    amount on a pairwise-unlinked pair. Route (2)'s magnitude has to come from
    a *derived configuration* — a geometry — and not from the pair's link type.

    This is a scope-(b) structural exclusion in the sense of AGENTS.md: the
    invariant cited is `LinkEmbedding.innerPairEnergy_le`, the separation bound
    §1 proves, and the exclusion is of *topological* lower bounds only. It says
    nothing against a geometric magnitude, which is what the framework would
    have to derive. -/
theorem no_positive_uniform_mutual_lower_bound (m : M) (s : ℝ) {F : ℝ}
    (hlb : ∀ R : ℝ, F ≤ (separatedLink m R).innerPairEnergy 0 1 s) : F ≤ 0 :=
  uniformLowerBound_nonpos hlb fun _ hε => innerPairEnergy_separatedLink_small m hε s

/-! ### §9e  Non-vacuity — the four hypotheses are jointly satisfiable, with `lk ≠ 0`

`four_pi_abs_lk_le_energy` carries four hypotheses. Nothing above rules out
their being jointly contradictory, in which case the theorem would be true of
nothing and the whole section would be the dressed-up tautology that
`QOU.MobiusEnergy` produced four of before the 2026-08-30 roast. §7 guards
itself this way (`inverse_square_mobiusInvariant`); §9 did not, and this closes
that gap.

The witness is deliberately the sharp case: it satisfies all four with
`lk = 1 ≠ 0` AND attains equality, so the bound is not merely non-vacuous but
cannot be improved by any constant. -/

end MobiusMutualChannel

end QOU
