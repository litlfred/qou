import { proposition } from "../../schema/builders";

/**
 * Up and down quarks share one braid word per generation and differ by the weight line, so the
 * product of the up and down mass determinants is a perfect square: it contributes no phase to
 * the strong-CP angle, provided a top row of the same shape exists.
 */
export default proposition({
  label: "prop:quark-word-mass-determinant",
  title: "Shared quark words make the quark-mass determinant a square",
  uses: ["def:up-quark", "def:down-quark", "rem:knot-particle-dictionary", "prose:sm-params-theta-qcd"],
  lean: {
    ref: "qou:QOU.StandardModel.QuarkWords.det_up_mul_det_down",
  },
  tags: ["standard-model", "quarks", "strong-cp"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-05",
      body:
        "Sorry-free, standard axioms (`QuarkWordMassDeterminant.lean`). Owner card 2026-12-05: " +
        "\"Derive separate u and d words\". Answer: under the current dictionary there are no " +
        "separate words; u and d share the generation word and differ by the K = q^{2T3} weight. " +
        "Scope: flavour-diagonal mass matrices of the form word part x weight part (this product " +
        "form is an assumption, not adopted as a mass definition); word masses and mu_u, mu_d open. " +
        "Needs a generation-3 up-type row: derived in prop:quark-top-row-from-weight-symmetry and restored in Table 4 (owner card 2026-12-05). " +
        "QuarkBraidChargeObstruction.lean still uses the superseded u = sigma, d = sigma^-1 reading. " +
        "Strong-CP epic qou-3aii.",
    },
  ],
});
