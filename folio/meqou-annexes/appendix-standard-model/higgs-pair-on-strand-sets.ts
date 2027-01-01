import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-pair-on-strand-sets",
  title: "A left and a right doublet on the sets of isospin strands",
  lean: { ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.higgs_pair", validation: "not_checked" },
  uses: ["meqou-foundations:prop:split-bundle-ladder-pair-operators", "prop:even-strand-generation", "prop:left-right-one-coupling"],
  cites: ["baez-huerta2010", "hall-harigaya2018"],
  tags: ["electroweak", "left-right", "higgs", "strand-sets"],
});
