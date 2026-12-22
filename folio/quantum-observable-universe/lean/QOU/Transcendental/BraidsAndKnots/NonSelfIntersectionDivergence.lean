import Mathlib.Data.Real.Basic
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Order.Filter.AtTopBot.Monoid

/-!
# `non_self_intersection` — the analytic statement

The declaration below takes the divergence of the closest-pair integral as a hypothesis.  The
content block's `lean.ref` names `non_self_intersection_of_uniform_contact`, in
`NonSelfIntersectionDivergence/UniformContact.lean`, which proves that divergence from a bound on
the separation that is uniform along the approach.  Both live behind the transcendental boundary
because their statements are limits over `ℝ`; the algebraic context form stays in
`QOU/BraidsAndKnots/non_self_intersection.lean`.

Archimedean step: T3 non_self_intersection (the categorical mass diverges as the closest separation decreases to `|ℏ_q|`)
-/

namespace QOU.BraidsAndKnots

/-- Reduction step for `cor:non-self-intersection`.

    Real `q > 0`, `q ≠ 1`, exclusion radius `h = |ℏ_q| = |1 − q⁻¹| > 0`.
    Along an approach of two non-adjacent arcs, `mass d` is the categorical
    mass `𝔪(ϱ)` at closest separation `d`, split as `mass d = pair d + rest d`:
    the two-point integral over a neighbourhood of the closest pair, and the
    remainder.  Hypotheses:

    * `hpair` — the closest-pair integral diverges as `d ↓ h`.  This is the
      consequence of (K) that the narrative proof derives: by (K) the
      integrand is `[2]_q / (r² − h²) > 0`, and its integral over a disc
      behaves like `log (1/(d − h))`.  It enters here as a hypothesis;
      `closest_pair_integral_tendsto_atTop` proves it from a uniform bound on the separation;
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
