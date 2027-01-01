import { table } from "../../schema/builders";
export default table({
  label: "tbl:particle-nf-table-table-data",
  title: "Particle braid normal forms in $H_3(q_0)$ across the six basis channels",
  uses: ["meqou-standard-model:tbl:knot-particle-dictionary-table1-data", "rem:particle-nf-table"],
  tags: [
    "archimedean-bridge","extracted-table"],
});
