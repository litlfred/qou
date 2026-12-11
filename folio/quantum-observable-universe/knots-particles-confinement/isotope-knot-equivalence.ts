import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isotope-knot-equivalence",
  title: "The isotope relation is an equivalence relation",
  lean: { ref: "qou:QOU.BraidsAndKnots.IsotopeKnot.equivalence",
    validation: "not_checked",
  },
  uses: ["def:isotope-knot"],
  tags: ["equivalence-relation", "isotope", "atom-knot"],
});
