import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:swap-pair-flat-direction",
  title: "With an exchange symmetry a light doublet has no self-coupling",
  lean: { ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.swap_flat", validation: "not_checked" },
  uses: ["meqou-foundations:prop:swap-symmetric-quartic-flat-direction", "prop:higgs-pair-on-strand-sets"],
  cites: ["hall-harigaya2018"],
  tags: ["electroweak", "left-right", "higgs", "strand-sets"],
});
