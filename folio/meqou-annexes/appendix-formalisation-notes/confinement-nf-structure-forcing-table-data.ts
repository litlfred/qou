import { table } from "../../schema/builders";
export default table({
  label: "tbl:confinement-nf-structure-forcing-table-data",
  title: "Data table from prop:confinement-nf-structure-forcing",
  uses: ["meqou-standard-model:prop:confinement-nf-structure-forcing"],
  tags: ["extracted-table"],
});
