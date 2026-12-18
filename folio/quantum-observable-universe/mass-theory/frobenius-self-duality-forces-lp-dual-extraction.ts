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
export default conjecture({
  label: "conj:frobenius-self-duality-forces-lp-dual-extraction",
  tracking: ["qou-zyed"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split per bean qou-zyed: the radical description, H_n/I_n = TL_n(q), non-degeneracy of the descended pairing and the self-duality isomorphism Obs_tau : TL_n -> TL_n^* are now prop:markov-quotient-frobenius-self-duality, proved in Lean (QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality.markov_quotient_frobenius_self_duality). The conjecture keeps only the LP shadow-price reading.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-zyed. The Lean FrobeniusSelfDualityForcesLPDualExtraction is a structure taking the trace and the pairing as data; the radical, the quotient TL_n(q), non-degeneracy and the LP reading are not formalised. Its prf: block is kept as a proof sketch. Conjecture propagation: prop:jucys-murphy-central-elements-qou listed it in uses[] without using it (removed); prf:spin-involution-lp-dual-invariance now cites LP strong duality directly.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration FrobeniusSelfDualityForcesLPDualExtraction is a structure carrying a cyclic, additive, non-degenerate trace; the radical I_n of the Markov trace at z = q³/(q²+1), the quotient H_n/I_n ≅ TL_n(q) and the extraction of the LP dual by Obs_τ are not formalised." },
  ],
  uses: ["prop:operator-selection-lp", "prop:wedderburn-trace-identity", "prop:markov-quotient-frobenius-self-duality"],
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
