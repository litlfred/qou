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
    ref: "qou:QOU.Mass.SelectionRule.selection_rule_every_item",
    validation: "validated",
  },
  uses: [],
  proofs: ["prf:selection-rule-anchors-c1-c3"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Mass.SelectionRule.selection_rule_every_item (HeckeTemperleyLieb/SelectionRuleEveryItem.lean); before, it named selection_rule_c3_anchor_derived only. The quotient in the hook formula is replaced by its defining equation, so the real numbers are now an ordered commutative ring in which 2 is a unit. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "note", date: "2026-11-20", body: "Lean: [`QOU.Mass.selection_rule_c1_real`](../../quantum-observable-universe/lean/QOU/Mass/QHookDimension.lean) and `QOU.Mass.selection_rule_c3_real` evaluate the sums over `dimQ` of the partitions of $2$ and $4$, where `dimQ` maps each partition shape through its conjugate and hook lengths to $[n]_q!$ divided by the hook $q$-integer product; the hook multiset of each shape is discharged by `decide`, and each identity closes by `field_simp; ring`." },
  ],
});
