import { table } from "../../schema/builders";
export default table({
  label: "tbl:mass-tower-coefficient-stratification-table1-data",
  title: "Correspondence between Bethe–Weizsäcker coefficients and curvature-rank Wedderburn strata $\\Lambda_k$",
  uses: ["conj:mass-tower-coefficient-stratification", "def:deep-block-trace-mass", "prop:plancherel-term-7-rescaling"],
  tags: ["extracted-table"],
});
