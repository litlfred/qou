import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coxeter-diagram-involution-fixed-subgroup",
  renamedFrom: ["prop:diagram-fold-fixed-subgroup"],
  title: "The subgroup fixed by a Coxeter diagram involution is a weighted Coxeter group, of type $\\mathrm{B}$ for $S_n$",
  lean: {
    ref: "qou:QOU.IwahoriHecke.Generic.fixed_subgroup_of_diagram_involution",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:coxeter-diagram-involution-fixed-subgroup"],
  cites: ["lusztig2003"],
  tags: ["type-b-folding", "coxeter-group", "weight-function"],
});
