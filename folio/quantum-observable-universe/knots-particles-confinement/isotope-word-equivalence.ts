import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isotope-word-equivalence",
  title: "The isotope relation is an equivalence relation",
  lean: { ref: "qou:QOU.BraidsAndKnots.IsotopeWord.equivalence",
    validation: "not_checked",
  },
  uses: ["def:isotope-word"],
  tags: ["equivalence-relation", "isotope", "atom-word"],
});
