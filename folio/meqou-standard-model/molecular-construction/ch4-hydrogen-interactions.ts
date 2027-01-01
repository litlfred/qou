import { remark } from "../../schema/builders";

/**
 * The crossings between two hydrogens of methane, and where the bond angles
 * of the chapter come from.
 */
export default remark({
  label: "rem:ch4-hydrogen-interactions",
  renamedFrom: ["rem:ch4-tetrahedral-from-phi1"],
  title: "Interactions between the hydrogens of methane",
  interprets: "prop:ch4-lp-dual-binding",
  uses: ["def:ch4-molecular-braid", "prop:ch4-lp-dual-binding"],
  tags: ["methane", "CH4", "tetrahedral", "bond-energy"],
});
