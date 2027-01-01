import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-pair-on-strand-sets",
  title: "A left and a right doublet on the sets of isospin strands",
  lean: { ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.higgs_pair", validation: "not_checked" },
  uses: ["prop:even-strand-generation", "meqou-foundations:prop:split-bundle-reflection-single-norm"],
  cites: ["baez-huerta2010", "hall-harigaya2018"],
  tags: ["electroweak", "left-right", "higgs", "strand-sets"],
});
