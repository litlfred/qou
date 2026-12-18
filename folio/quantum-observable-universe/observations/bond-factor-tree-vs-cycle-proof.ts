import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-factor-tree-vs-cycle",
  title: "Proof that tree bonds share one trace factor and cycle bonds do not",
  uses: ["prop:bond-factor-tree-vs-cycle"],
  cites: ["jones1987"],
  lean: { ref: "qou:QOU.Nuclear.BondFactorTreeVsCycle.bond_factor_tree_vs_cycle_statement" },
});
