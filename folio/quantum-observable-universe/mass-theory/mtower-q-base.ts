import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-q-base",
  title: "The $q$-base expansion of $1/(n\\,[n]_q)$, the radial weights and the two-row Markov parameter",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Backing.MtowerQBase.mtower_q_base", validation: "validated" },
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean (no sorry; axioms propext, Classical.choice, Quot.sound): (1) `QCalculus/BraidKnot/QDilogCoeffHasSum.lean` (`hasSum_coeff`); (2), (3) `QCalculus/BraidKnot/MTowerPrefactor.lean` (`radial_weights_hasSum`, `markov_param_convD`). Claim table: `computations/probes/mtower/f9_claim_table.md`. The product form of −Li_2^q(−x) is identified with the series by the uniqueness statement of prop:mtower-radial-trace-log.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "The paragraph after items (1)–(3) (the product form of −Li_2^q(−x), the reading of h as reciprocal radial weight, and the Schur–Weyl reading of z) was not proved by prf:mtower-q-base or the Lean bundle; it moved to rem:mtower-q-base-product-form under owner standing rule 2026-12-11 (3), with the convergence range |x| < q made explicit. The conj:quantum-dilogarithm use moved with it.",
    },
  ],
});
