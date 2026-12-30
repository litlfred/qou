import { proposition } from "../../schema/builders";

/**
 * Up and down quarks share one braid word per generation and differ by a dual pair of weights
 * x_k, x_k^-1 chosen per generation, so the product of the up and down mass determinants is a
 * perfect square (and m_c m_s = m_1^2): it contributes no phase to the strong-CP angle, provided
 * a top row of the same shape exists.
 */
export default proposition({
  label: "prop:quark-word-mass-determinant",
  title: "Shared quark words make the quark-mass determinant a square",
  uses: [
    "meqou-standard-model:def:up-quark",
    "meqou-standard-model:def:down-quark",
    "meqou-standard-model:rem:knot-particle-dictionary",
    "prose:sm-params-theta-qcd",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.QuarkWords.quark_word_determinant_every_item",
  },
  tags: ["standard-model", "quarks", "strong-cp"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.StandardModel.QuarkWords.quark_word_determinant_every_item (QOU/StandardModel/QuarkWordDeterminantEveryItem.lean); before, it named det_square_of_generation_weights only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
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
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "(Superseded 2026-12-28.) Premise restated (owner card 2026-12-26, \"Per-generation weights + Lean PR\", decision " +
        "cmsg_01CLiYvjTLE97k3bqmy2GDQM1uHMv7qCcTpoAKP3aw8ppu): shared weights w+, w- replaced by a " +
        "per-generation dual pair x_k, x_k^-1 (massUpGen, massDownGen). The square and theta-bar = 0 " +
        "hold (det_square_of_generation_weights, det_product_nonneg_of_generation_weights, " +
        "det_product_pos_of_generation_weights); the shared case is the constant x_k = q⁻¹ " +
        "(massUp_eq_massUpGen_const). Item 3 adds charm/strange: charm_mul_strange_of_generation_weights " +
        "(m_c m_s = m_1^2) and charm_eq_sq_mul_strange (m_c = x_1^2 m_s). The shared reading forced " +
        "m_u/m_d = m_c/m_s = m_t/m_b, clashing with m_u < m_d and m_t > m_b; the restatement removes it. " +
        "x_k and m_k open. Sorry-free, CommRing R, units only.",
    },
  ],
});
