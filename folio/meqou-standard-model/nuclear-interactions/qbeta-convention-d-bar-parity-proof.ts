import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qbeta-convention-d-bar-parity",
  of: "prop:qbeta-convention-d-bar-parity",
  uses: [
    "prop:qbeta-convention-d-bar-parity",
    "meqou-geometry-and-mass:prop:h3-markov-wenzl-weights",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.QBetaConventionDBarParity.qbeta_convention_d_bar_parity_complete",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "In addition to the cleared-denominator polynomial and positivity steps in the narrative proof, `QOU/Nuclear/QBetaConventionDBarParityComplete.lean` ties Item 3 directly to the $H_3(q)$ Markov trace character expansion (`h3_markov_wenzl_weights`, `h3_markov_general_z_character_expansion`) and proves the $3 \\to 2$ Wedderburn block-positivity collapse (`h3_wedderburn_three_blocks_at_zC_collapse_to_two_at_zD`).",
    },
  ],
});
