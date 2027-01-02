import Mathlib.Tactic

/-!
**Superseded 2027-01-02.** The block is now `prop:confinement-nf-structure-forcing`:
the channel program has a closed-form active set, the sign channel is a
pole-order maximiser in it for every positive braid, and the claim fails for
braids with inverse letters. See `QOU.BraidsAndKnots.ConfinementLocalisationCounterexample`.
This abstract class is kept for downstream references only.
-/

/-!
# QOU.BraidKnot.ConfinementNfStructureForcing — conjectural class (§3b), content-bearing

**§3b class axiomatisation** for content block
[`conj:confinement-nf-structure-forcing`](../../../quantum-observable-universe/mass-habiro-plancherel/confinement-nf-structure-forcing.md):
*Confinement → NF-structure forcing.*

Given a compound braid `β = β₁ ⋆ I ⋆ β₂ ∈ Bₙ` across a basis interface
`I`, **assuming the confinement hypothesis `|A| < n!`** (the active
LP/SDP set `A` is a proper subset of all `n!` partition channels), the
class carries the conjecture's content, **NF-support localisation**: the
Wedderburn maximiser `λ⋆ = argmax_λ ord⁻_{q=0} χ_λ(T_β)` lies in the active
set (`λ⋆ ∈ A`).

A second part, `shift_NF(β) = α_shift(I) + Δ` with `|Δ| ≤ duality_gap(β)`,
was removed (owner card 2026-12-31, "A Drop part 2 (Recommended)"): its own
witness `computations/lp-confinement-nf-forcing.witness.json` has gap `0` in
all six cases and `Δ = 0, 2, 2, 0, 2, 3`, so the bound fails in four of them.

Per AGENTS.md §3b-cond we provide **no global instance**: supplying one
means exhibiting the actual QOU objects (the active set and the Wedderburn
maximiser of a real compound braid) together with the localisation fact —
which is exactly the open conjecture. The honest
open state (§3b-tax) is a content-bearing class with no instance.
Downstream theorems may take `[ConfinementNfStructureForcing]` as an
explicit `[Instance]` hypothesis to derive rigorous-conditional results
(§3b-cond).
-/

namespace QOU.BraidKnot

/-- **Confinement → NF-structure forcing** — §3b conjecture class carrying
    the localisation content.

    Conjectural class — see
    [`conj:confinement-nf-structure-forcing`](../../../quantum-observable-universe/mass-habiro-plancherel/confinement-nf-structure-forcing.md). -/
class ConfinementNfStructureForcing where
  -- Witness: computations/none
  /-- The active LP/SDP set `A ⊆ {λ ⊢ n}` of partition labels with
      `y_λ⋆ > 0`, indexed as `ℕ`. -/
  activeSet : Finset ℕ
  /-- The confinement bound `n!` (the order of `Sₙ`). -/
  nFactorial : ℕ
  /-- **Confinement hypothesis** `|A| < n!`: the active set is a proper
      (confined) subset of all `n!` partition channels. -/
  confinement : activeSet.card < nFactorial
  /-- The Wedderburn maximiser `λ⋆ = argmax_λ ord⁻_{q=0} χ_λ(T_β)`. -/
  lambdaStar : ℕ
  /-- **Part 1 (NF-support localisation).** The maximiser resides
      strictly inside the active set: `λ⋆ ∈ A`. -/
  localisation : lambdaStar ∈ activeSet

-- The conjecture itself.  Per AGENTS.md §3b-cond we provide NO global
-- instance — an instance is exactly the open conjecture (see the module
-- docstring).  Honest open state (§3b-tax): content-bearing class, no
-- instance.
-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/confinement-nf-structure-forcing.ts

end QOU.BraidKnot
