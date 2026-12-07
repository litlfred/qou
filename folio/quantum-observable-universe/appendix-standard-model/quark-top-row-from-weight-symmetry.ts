import { proposition } from "../../schema/builders";

/**
 * The fibre on a quark strand is the fundamental representation of U_q(sl2), whose raising
 * operator sends the down weight to the up weight; so a generation word carrying the bottom
 * also carries an up-type (top) strand, and the three-generation mass determinant is a square.
 */
export default proposition({
  label: "prop:quark-top-row-from-weight-symmetry",
  title: "The generation-3 up-type strand from the weight symmetry of the fibre",
  uses: [
    "prop:quark-word-mass-determinant",
    "def:up-quark",
    "def:down-quark",
    "rem:knot-particle-dictionary",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.QuarkWords.up_mem_of_down_mem",
  },
  tags: ["standard-model", "quarks", "strong-cp", "generations"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-05",
      body:
        "Sorry-free, standard axioms (`QuarkTopRowFromWeightSymmetry.lean`). Owner card " +
        "2026-12-05: \"Derive the top row\". Owner card 2026-12-05 \"Restore the top row\" " +
        "(card cmsg_01CLiYvjTLE97k3bqmy2GDQMYMXEmNbE894YQZnMGiPe92) replaced the 2026-12-03 " +
        "\"keep top deprecated\": Table 4 now lists the top. Word masses, mu_u, mu_d open. " +
        "Strong-CP epic qou-3aii.",
    },
  ],
});
