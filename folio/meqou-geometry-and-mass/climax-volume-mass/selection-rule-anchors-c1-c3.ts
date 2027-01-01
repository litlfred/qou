import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:selection-rule-anchors-c1-c3",
  title:
    "Per-component selection rule $\\frac{1}{c+1}\\sum_{\\lambda\\vdash c+1} \\dim_q V_\\lambda$ at c=1, c=3",
  tags: [
    "selection-rule",
    "linking-weight",
    "wedderburn",
    "gelfand",
    "family-a",
    "lean",
  ],
  lean: {
    ref: "qou:QOU.Mass.selection_rule_c3_anchor_derived",
    validation: "validated",
  },
  uses: [],
  proofs: ["prf:selection-rule-anchors-c1-c3"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Lean: [`QOU.Mass.selection_rule_c1_real`](../../quantum-observable-universe/lean/QOU/Mass/QHookDimension.lean) and `QOU.Mass.selection_rule_c3_real` evaluate the sums over `dimQ` of the partitions of $2$ and $4$, where `dimQ` maps each partition shape through its conjugate and hook lengths to $[n]_q!$ divided by the hook $q$-integer product; the hook multiset of each shape is discharged by `decide`, and each identity closes by `field_simp; ring`." },
  ],
});
