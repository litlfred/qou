import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutral-bonds-least-action",
  title: "The fewest crossings make every bond neutral",
  lean: { ref: "qou:QOU.Nuclear.NeutralBondsLeastAction.neutral_bonds_of_least_crossings" },
  uses: ["prop:port-budget-neutral-nucleons", "meqou-foundations:prop:least-action-principle", "meqou-foundations:def:fixed-strand-q-ilp"],
  proofs: ["prf:neutral-bonds-least-action"],
  tracking: ["qou-6ldx"],
  tags: ["nuclear-binding", "colour-neutrality", "least-action"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, `QOU/Nuclear/NeutralBondsLeastAction.lean`. Items 1 and 2 are the linked theorem and `moved_lt_two_mul_cost_of_not_neutral`; item 3 is `circle_flux` and `circle_cost`; item 4 is `swaps_weigh_most`, `swaps_weigh_least` and `weight_lt_one_iff`. That m - c is the least number of crossings is argued in the proof text and is a definition (`cost`) in Lean. Follows the owner's remarks of 2027-01-02 14:38Z to 14:40Z. Bean qou-6ldx. Audit docs/audits/2027-01-02-neutral-bonds-from-least-action.md." },
  ],
});
