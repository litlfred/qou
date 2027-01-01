import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:diagram-fold-fixed-subgroup",
  title: "The subgroup fixed by a diagram involution is a Coxeter group, of type $\\mathrm{B}$ for $S_n$",
  proofs: ["prf:diagram-fold-fixed-subgroup"],
  cites: ["lusztig2003"],
  lean: {
    ref: "qou:QOU.IwahoriHecke.Generic.fixed_subgroup_of_diagram_involution",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:coxeter-diagram-involution-fixed-subgroup"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "New block (bean qou-lodm). Lean, axioms propext, Classical.choice, Quot.sound: the criterion `CoxeterCriterion.IsLengthSystem.coxeterSystem` and `length_eq_sum`; the general case `Generic.fixedCoxeterSystem`, `Generic.length_eq_sum_weights`; type A `Generic.typeB`, `Generic.length_eq_sum_typeB`, `Generic.fixedW_eq_centralizer`.",
    },
  ],
  tags: ["type-b-folding", "coxeter-group", "weight-function"],
});
