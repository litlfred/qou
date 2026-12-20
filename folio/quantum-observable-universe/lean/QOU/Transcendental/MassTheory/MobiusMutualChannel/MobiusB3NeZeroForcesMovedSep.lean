import QOU.Transcendental.MassTheory.MobiusMutualChannel.MobiusB3EqZeroOfSepEq
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 24 of 25: `mobius_b3_ne_zero_forces_moved_sep`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mobius_b3_ne_zero_forces_moved_sep
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
open CrossingModelPairLocality
variable {M : Type*}

/-- **THE LOCALISATION.** A nonzero 3-body cumulant from this channel forces the
    assemblies to have moved the pair's separations.

    So route (2)'s entire many-body content is the configuration change — read
    with §9d, which rules out a topological floor, every number the channel can
    supply is a derived geometry. AME2020's `b₃ = +1.4262225` MeV is nonzero, so
    the hypothesis is not idle. -/
theorem mobius_b3_ne_zero_forces_moved_sep (Lpair : LinkEmbedding M 4)
    (Ltriple : Fin 4 → LinkEmbedding M 4) (Lquad : LinkEmbedding M 4) (s : ℝ)
    {i j k : Fin 4}
    (hb3 : (mobiusCrossingModel Lpair Ltriple Lquad s).toBindingMap.b3 i j k ≠ 0) :
    ¬ ((∀ k' i' j' t, (Ltriple k').sep i' s j' t = Lpair.sep i' s j' t) ∧
       (∀ i' j' t, Lquad.sep i' s j' t = Lpair.sep i' s j' t)) := by
  rintro ⟨h3, h4⟩
  exact hb3 (mobius_b3_eq_zero_of_sep_eq Lpair Ltriple Lquad s h3 h4 i j k)

/-! ### 9h. The charge-ANTISYMMETRIC content is the configuration difference too

§9g localises the channel's *many-body* content in the configuration change.
This localises its **charge-antisymmetric** content in the same place, and the
argument is one observation about the signature rather than anything new:

**`mobiusCrossingModel` takes no charge argument.** Its only inputs are link
embeddings and the arclength `s`; `CrossingModel` carries `w2`, `w3`, `w4` and
nothing else; `toBindingMap` is built from those three; and `BindingMap.b3` is
`triple i j k - (pair i j + pair i k + pair j k)`. So there is no point in the
chain at which a proton differs from a neutron. Two nuclei are two
*instantiations* of one functional.

Hence if two instantiations agree on the pair and triple separations, their `b₃`
agree — and the contrapositive is the statement this channel owes: **any nonzero
difference in `b₃` between two instantiations forces their separations to
differ.**

**Why this matters to the EM arc.** `qou-9v7t` splits the measured A = 3
cumulant by isospin and names the halves: `b3_sym = 1.4262225` MeV, *"the strong
channel's obligation"*, against `b3_asym = 0.3818775` MeV, *"the EM channel's"*.
The corpus's own summary of that split is that **the framework has no EM term in
any per-bond factor** (`f_pp = z`, `f_nn = z - h`, `f_pn = z - h(1/2 - δ/4)` —
charge-*labelled* but not charge-*coupled*). The result below says route (2)
does not need one: whatever charge-antisymmetric number this channel can supply
is a derived geometry, exactly as §9g found for the many-body number. One
obligation, not two.

**Two scope notes, both load-bearing.**

*Arity.* `CrossingModel` is `Fin 4`-indexed, so `b3 i j k` is a triple's cumulant
*inside* a four-component model, while the mirror pair ³H/³He is A = 3. The
theorem below is therefore stated for two arbitrary instantiations, which is what
is proved; reading them as ³H and ³He is an interpretation, and it carries that
spare fourth component with it.

*Not claimed.* That the mirror partners' separations **do** differ in this
framework, nor by how much — the same open item as §9g (`qou-a2w5`), now
reached from the charge side as well. In particular this is **not** a prediction
of `b3_asym`; it is a statement about where any such prediction would have to
come from. -/

end MobiusMutualChannel

end QOU
