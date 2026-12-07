import Mathlib.Data.Real.Basic
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Order.Filter.AtTopBot.Monoid

/-!
# QOU.Braiding.non_self_intersection — categorical Möbius energy diverges at self-intersection

**Proposition** ([`prop:non-self-intersection`](../../../quantum-observable-universe/braids-and-knots/non-self-intersection.md)).

*Let `ϱ` be a knot embedding with categorical Möbius energy
`E_cat(ϱ)`, and let `q ≠ 1` be the substrate parameter.  The
non-cocommutativity of the Hopf structure at `q ≠ 1` provides a
categorical obstruction to self-intersection: the energy
`𝔪(ϱ)` diverges whenever two non-adjacent strands of `ϱ` approach
within the fibre `τ(A)`.*

The Lean encoding records the divergence claim as a `∀ M, ∃ ε,
distance < ε → energy > M` statement against an abstract
`NonSelfIntersectionContext`.

-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/non-self-intersection.md
-/

namespace QOU.Braiding

/-- Abstract context for the non-self-intersection divergence claim. -/
class NonSelfIntersectionContext where
  /-- The substrate parameter `q`, with `q ≠ 1`. -/
  q : ℝ
  q_ne_one : q ≠ 1
  /-- The categorical Möbius energy of a knot embedding `ϱ`. -/
  E_cat : ℝ → ℝ                     -- ϱ-parameter → ℝ
  /-- A "minimum strand separation" function for the embedding. -/
  strandSeparation : ℝ → ℝ          -- ϱ-parameter → minimum non-adjacent distance
  /-- Manuscript divergence claim: the categorical Möbius energy
      diverges as the strand separation shrinks. -/
  claim_energy_diverges : ∀ (M : ℝ),
    ∃ ε > 0, ∀ ϱ, strandSeparation ϱ < ε → M < E_cat ϱ

/-- **Energy diverges at self-intersection** ([`prop:non-self-intersection`]).

    For every threshold `M`, there exists a separation tolerance `ε`
    such that any knot whose strand separation is below `ε` has
    Möbius energy above `M`.

    Not derived here: this returns the class field
    `NonSelfIntersectionContext.claim_energy_diverges` as it is, so the
    content is carried by that hypothesis. A derivation is pending (§3b
    placeholder). -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/non-self-intersection.md
theorem non_self_intersection
    [ctx : NonSelfIntersectionContext] (M : ℝ) :
    ∃ ε > 0, ∀ ϱ, ctx.strandSeparation ϱ < ε → M < ctx.E_cat ϱ :=
  ctx.claim_energy_diverges M

end QOU.Braiding

namespace QOU.BraidsAndKnots

/-- **Proposition (`prop:non-self-intersection`).**

    Real `q > 0`, `q ≠ 1`, exclusion radius `h = |ℏ_q| = |1 − q⁻¹| > 0`.
    Along an approach of two non-adjacent arcs, `mass d` is the categorical
    mass `𝔪(ϱ)` at closest separation `d`, split as `mass d = pair d + rest d`:
    the two-point integral over a neighbourhood of the closest pair, and the
    remainder.  Hypotheses:

    * `hpair` — the closest-pair integral diverges as `d ↓ h`.  This is the
      consequence of (K) that the narrative proof derives: by (K) the
      integrand is `[2]_q / (r² − h²) > 0`, and its integral over a disc
      behaves like `log (1/(d − h))`.  That two-dimensional estimate is not
      formalised here, so it enters as a hypothesis;
    * **(B)** `hB` — the remainder stays bounded below during the approach.

    Conclusion: `𝔪(ϱ) → ∞` as `d ↓ |ℏ_q|`. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection
theorem non_self_intersection {q : ℝ} (_hq0 : 0 < q) (_hq1 : q ≠ 1)
    (mass pair rest : ℝ → ℝ)
    (hsplit : ∀ d, mass d = pair d + rest d)
    (hpair : Filter.Tendsto pair (nhdsWithin |1 - q⁻¹| (Set.Ioi |1 - q⁻¹|)) Filter.atTop)
    (hB : ∃ b : ℝ, ∀ d, b ≤ rest d) :
    Filter.Tendsto mass (nhdsWithin |1 - q⁻¹| (Set.Ioi |1 - q⁻¹|)) Filter.atTop := by
  obtain ⟨b, hb⟩ := hB
  have h : mass = fun d => pair d + rest d := funext hsplit
  rw [h]
  exact Filter.tendsto_atTop_add_right_of_le _ b hpair (fun d => hb d)

end QOU.BraidsAndKnots
