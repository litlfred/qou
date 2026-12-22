import QOU.Transcendental.MassTheory.MobiusMutualChannel.ZeroMeanMutualKernelWIntegralZero
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 10 of 25: `weightedPairMean_one`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 weightedPairMean_one
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **`w = 1` recovers §5 exactly**, so the flat-measure statement is the
    constant-density instance of the general one rather than a separate claim. -/
theorem weightedPairMean_one (L : LinkEmbedding M n) (i j : Fin n) (s : ℝ) :
    L.weightedPairMean i j s (fun _ => 1) = L.innerPairEnergy i j s := by
  unfold weightedPairMean innerPairEnergy
  simp

end LinkEmbedding


/-! ## 7. The discriminator: Möbius invariance FORCES the inverse square

§§1-6 are **admissibility**: the mutual channel is integrable, blind to
orientation, bounded away from zero, and (after subtracting its own mean)
satisfies O2 against any density. Every one of those is a test that many
candidate kernels pass, so clearing them is not evidence for this channel over
another orientation-blind functional of separation. Bean `qou-o6ml` records the
resulting blocker: route (2) needs a *discriminating* observable, and `κ(A)`
cannot be it (#7020/#7080 proved that series constrains only the product
`s·p`).

This section supplies one, and it is the property that singles out the
Möbius/O'Hara energy among knot energies in the first place: **invariance under
Möbius transformations of the ambient space**.

**What makes it statable here.** A Möbius transformation is a map of `ℝ³ ∪ {∞}`,
and `LinkEmbedding` carries no ambient geometry — only `sep`, a real-valued
separation. But the classical transformation law under an inversion centred at
a point `a` is itself a statement about *distances*:

    |I(x) − I(y)| = |x − y| / (|x − a| · |y − a|)          (chord)
    |I(γ(s))′|    = 1 / |γ(s) − a|²                        (arclength element)

so the invariance condition can be written entirely in the language `sep`
already speaks. Those two laws are classical and are **assumed** here with a
citation, not derived; what is proved is what they force.

**What they force, and it is the whole point.** Not merely that `1/d²` happens
to be invariant — that the exponent is the ONLY one that can be. A functional
`f` of separation, carried against the arclength density, is Möbius invariant
**iff** `f(d) = f(1)/d²`. So the inverse square is not an ansatz and not a
choice: it is the unique orientation-blind kernel compatible with the symmetry.

**And it pins the density §6 deliberately left free.** §6 proved O2 against an
arbitrary `w`, with the honest note that `LinkEmbedding` supplies nothing that
would select one. Möbius invariance selects it: the Jacobian factors
`1/|γ − a|²` are exactly what cancel the chord factors, and §7c below shows the
flat parameter measure `ds dt` fails. So the two sections compose — §6 removed
an unnamed assumption, §7 derives the thing it left open, and neither
introduces a free parameter.

-- Ref: [ohara1991] https://doi.org/10.1016/0040-9383(91)90010-2
-- Ref: [freedman1994] https://doi.org/10.2307/2946626
-/

namespace MobiusMutualChannel


/-! ## 9. The LINK version of Theorem D — it EXISTS, it is ELEMENTARY,
       and it is VACUOUS exactly where this framework needs it

`qou-dux3` records the gap this section closes and re-opens one level down:
BFHW's Theorem D, `2π c([γ]) + 4 ≤ E(γ)`, bounds the **self** energy of a knot
by its crossing number, and §7's triage recorded that it is not statable here
because `LinkEmbedding` carries no crossing data. The mutual channel needs a
**link** analogue, and the bean's verdict was that none was found.

**There is one, and it is elementary.** Write the Gauss linking integral

  lk(γ₁,γ₂) = (1/4π) ∬ det(γ̇₁(s), γ̇₂(t), γ₁(s) − γ₂(t)) / |γ₁(s) − γ₂(t)|³ ds dt

and bound the integrand by `|det(a,b,c)| ≤ ‖a‖‖b‖‖c‖`. The `‖c‖` cancels one
power of the denominator and what is left is **exactly** the Möbius mutual
integrand `‖γ̇₁‖‖γ̇₂‖ / |γ₁ − γ₂|²`. Hence

  4π |lk(γ₁,γ₂)| ≤ E_mutual(γ₁,γ₂).

No O'Hara theorem, no minimiser, no compactness — the mutual channel has no
diagonal (the whole point of this file), so the integral exists by §3 and the
bound is monotonicity applied to a pointwise inequality proved by `ring`.

Note what supplies the inverse square: the Gauss integrand carries `|c|³` in
the denominator and one power is spent on `|c|` from the determinant bound.
So the kernel §7/§8 force by Möbius invariance is **the same** kernel for which
this topological lower bound exists. That is a consistency check on §7, not a
new assumption.

### THE RESULT IS A NEGATIVE, AND THAT IS THE POINT

`qou-o6ml`'s gate for route (2) is that the mutual channel be **nonzero on a
pairwise-unlinked pair** — every pairwise `lk_ij` of the Borromean link is `0`
(`mirror_split_s3_em_functional_probe.py` A3). Against that gate this bound is
**empty**: `lk = 0` makes it read `0 ≤ E_mutual`, which §3's
`innerPairEnergy_nonneg` already gives unconditionally and with no hypotheses
at all. `lk_bound_iff_nonneg_of_lk_zero` states that degeneration as an `iff`
so the claim "it adds nothing" is itself proved rather than asserted.

And the failure is not an artefact of this particular bound. §9d shows that
**no positive constant lower-bounds the mutual pair energy at all**: the
`separatedLink` family realises every sufficiently small positive value, via
§3's own `innerPairEnergy_le`. So the mutual Möbius channel is a *geometric*
quantity, and any magnitude route (2) supplies must come from a **derived
configuration**, never from the pair's topology.

### AND IT IS NOT A TAUTOLOGY — §9e

§9e exhibits data satisfying all four hypotheses of
`four_pi_abs_lk_le_energy` with `lk ≠ 0`, so the theorem is true of something;
and `four_pi_is_the_largest_constant` shows `4π` is the largest constant that
can stand in front of `|lk|`, so the bound is sharp rather than merely valid.
Without the first of those, nothing here rules out the four hypotheses being
jointly contradictory — the dressed-up-tautology shape the 2026-08-30 roast
found four of in `QOU.MobiusEnergy`.

### WHAT IS ASSUMED, AND IT IS ONE THING

Gauss's integral formula for the linking number — classical, and carried as an
explicit hypothesis `hgauss` of `four_pi_abs_lk_le_energy` rather than as a
class field, so that a reader can see it is an input. Monotonicity and oddness
of the integral are the other two hypotheses; both are standard properties of
the Lebesgue integral and neither is the conclusion in disguise. The pointwise
domination is **not** assumed: §9b proves it.

### WHAT IS NOT CLAIMED

That `inf E_mutual = 0` over an **isotopy class**. `LinkEmbedding` carries no
isotopy data, so the statement below quantifies over the `separatedLink`
family, not over the configurations reachable from a fixed link. Upgrading it
would need the classical fact that a pairwise-unlinked pair is isotopic to a
split link; that is true and is *not* formalised here. The weaker statement is
already enough to kill a universal positive constant, which is what a
topological bound would have to be.
-/

variable {M : Type*}


/-! ### §9a  The determinant bound in ℝ³ — pure algebra -/


/-- The Euclidean norm on ℝ³, in coordinates. -/
noncomputable def nrm3 (x₁ x₂ x₃ : ℝ) : ℝ := Real.sqrt (x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2)

end MobiusMutualChannel

end QOU
