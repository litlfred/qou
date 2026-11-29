import { proposition } from "../../schema/builders";

/**
 * Structural justification for the LP-dual formulation of mass.
 *
 * The Markov trace τ on H_n(R, q) is non-degenerate (Frobenius
 * pairing). This makes (H_n(R,q), τ) a Frobenius algebra, hence
 * canonically self-dual: there is an isomorphism
 *
 *     Φ : H_n → H_n*,    a ↦ τ(a · −).
 *
 * In the operator-selection LP, the primal variable is the
 * nuclear braid x ∈ H_n; the dual variable u ∈ H_n* lives in
 * the dual space. Frobenius self-duality identifies these two
 * spaces — strong duality is structural, not analytic.
 *
 * Consequence: the Observation Frame (the τ-extraction of an
 * observable) does not "choose" between primal and dual — it
 * extracts both simultaneously. Each mass-formula coefficient
 * is therefore canonically a *shadow price*, not a primal
 * value. This is the structural reason every BW-style
 * coefficient at every filtration level ℓ is an LP-dual.
 *
 * This block is the foundation for
 * prop:mass-formula-iterative-lp-dual.
 */
export default proposition({
  label: "prop:frobenius-self-duality-forces-lp-dual-extraction",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration FrobeniusSelfDualityForcesLPDualExtraction is a structure carrying a cyclic, additive, non-degenerate trace; the radical I_n of the Markov trace at z = q³/(q²+1), the quotient H_n/I_n ≅ TL_n(q) and the extraction of the LP dual by Obs_τ are not formalised." },
  ],
  uses: ["prop:operator-selection-lp", "prop:wedderburn-trace-identity"],
  title:
    "Frobenius self-duality of $(H_n(R,q),\\tau)$ forces $\\tau$-extraction to produce LP-dual variables",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FrobeniusSelfDualityForcesLPDualExtraction",
    validation: "not_checked",
  },
  tags: [
    "frobenius-self-duality",
    "lp-duality",
    "shadow-price",
    "markov-trace",
    "observation-frame",
    "structural-justification",
  ],
});
