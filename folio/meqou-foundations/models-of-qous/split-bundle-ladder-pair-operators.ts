import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-ladder-pair-operators",
  renamedFrom: ["prop:higgs-pair-on-strand-sets"],
  title: "Commuting ladder pairs, toggle exchange, and balanced Levi weights on $2^5$ subsets",
  lean: { ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.higgs_pair", validation: "not_checked" },
  uses: ["prop:split-bundle-reflection-single-norm"],
  tags: ["algebra", "split-strand-bundle", "balanced-levi-grading", "commutative-ring"],
  cites: ["baez-huerta2010"],
});
