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
    "meqou-standard-model:def:up-quark",
    "meqou-standard-model:def:down-quark",
    "meqou-standard-model:rem:knot-particle-dictionary",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.QuarkWords.top_row_every_item",
  },
  tags: ["standard-model", "quarks", "strong-cp", "generations", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.QuarkWords.top_row_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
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
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Item 3 narrowed: flavour_counts_equal only counts pairs in Fin n x Fin 2, so that the flavour-resolved quarks are these pairs (each generation strand carrying the whole fibre V) is now stated as the taken carrier, with item 1 as the reason it holds both weight lines. Proof rewritten to explain the mechanism (E raises v- to v+, so a generation with the bottom weight carries the top weight) instead of listing the Lean steps. Review sm3 (disagree, list-like).",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Item 4 generalised to per-generation dual weights x_k, x_k^-1 (owner card 2026-12-26, decision " +
        "cmsg_01CLiYvjTLE97k3bqmy2GDQM1uHMv7qCcTpoAKP3aw8ppu): det_square_three_generations_of_generation_weights; " +
        "det_square_three_generations is kept as its shared-weight case x_k = q.",
    },
  ],
});
