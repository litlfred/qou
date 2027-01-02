import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dominance-is-the-bruhat-order",
  of: "prop:dominance-is-the-bruhat-order",
  title: "Proof: Dominance of row-standard tableaux is the Bruhat order",
  uses: ["prop:dominance-is-the-bruhat-order", "prop:bruhat-order-by-ranks"],
  lean: { ref: "qou:QOU.BraidKnot.CompositionDominanceBruhat.dominates_iff_bruhatLe" },
});
