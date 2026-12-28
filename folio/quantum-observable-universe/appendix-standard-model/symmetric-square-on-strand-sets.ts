import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:symmetric-square-on-strand-sets",
  title: "A strand changes at most once: the traceless symmetric square does not couple to strand sets",
  lean: { ref: "qou:QOU.StandardModel.SymmetricSquareOnStrandSets.symmetric_square_on_strand_sets", validation: "not_checked" },
  uses: ["prop:even-strand-generation"],
  cites: ["hall-harigaya2019", "baez-huerta2010"],
  tags: ["electroweak", "left-right", "higgs", "strand-sets"],
});
