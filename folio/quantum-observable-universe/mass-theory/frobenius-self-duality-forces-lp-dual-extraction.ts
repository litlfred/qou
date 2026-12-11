import { conjecture } from "../../schema/builders";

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
 * spaces — conjecturally, strong duality is structural, not analytic.
 *
 * Consequence: the Observation Frame (the τ-extraction of an
 * observable) does not "choose" between primal and dual — it
 * extracts both simultaneously. Each mass-formula coefficient
 * would then be canonically a *shadow price*, not a primal
 * value. This would explain why every BW-style
 * coefficient at every filtration level ℓ is an LP-dual.
 *
 * Status: conjecture. This block is the intended foundation for
 * prop:mass-formula-iterative-lp-dual.
 */
export default conjecture({
  label: "conj:frobenius-self-duality-forces-lp-dual-extraction",
  tracking: ["qou-zyed"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Kind change proposition -> conjecture (owner card 2026-12-11, \"Apply all\"). Open: that the trace pairing on TL_n(q) is unimodular over R (not only non-degenerate over the fraction field), and that tau-extraction gives the LP shadow prices rather than being renamed as them. Bean qou-zyed. The argument is kept in the proof block `prf:frobenius-self-duality-forces-lp-dual-extraction`, which opens by saying it supports and does not prove the conjecture (the merge with origin/main kept main's block, so the planned label rem:frobenius-self-duality-forces-lp-dual-extraction-argument was not created)." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-zyed. The Lean FrobeniusSelfDualityForcesLPDualExtraction is a structure taking the trace and the pairing as data; the radical, the quotient TL_n(q), non-degeneracy and the LP reading are not formalised. Its prf: block is kept as a proof sketch. Conjecture propagation: prop:jucys-murphy-central-elements-qou listed it in uses[] without using it (removed); prf:spin-involution-lp-dual-invariance now cites LP strong duality directly.",
    },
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
