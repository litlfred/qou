import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dominance-is-the-bruhat-order",
  title: "Dominance of row-standard tableaux is the Bruhat order",
  lean: { ref: "qou:QOU.BraidKnot.CompositionDominanceBruhat.dominates_iff_bruhatLe" },
  proofs: ["prf:dominance-is-the-bruhat-order"],
  uses: ["prop:bruhat-order-by-ranks", "prop:murphy-basis"],
  cites: ["dipper-james1986", "mathas1999"],
  tags: ["bruhat-order", "young-tableaux", "dominance-order", "symmetric-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 4). Lean: dominates_iff_bruhatLe (BraidKnotOctonion/CompositionDominanceBruhat.lean), for every composition of n, n at least 1, with tableaux given by their permutations. HeckeTemperleyLieb/DominanceIsBruhat.lean has the case of a partition for tableaux as fillings (dominance_iff_bruhatLe). A script compared the two orders for seven shapes with at most 5 cells." },
  ],
});
