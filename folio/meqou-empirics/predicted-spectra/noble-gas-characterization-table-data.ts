import { table } from "../../schema/builders";
export default table({
  label: "tbl:noble-gas-characterization-table-data",
  title: "Closed-shell partitions $2n^2$ and atomic numbers of the noble gases",
  uses: ["meqou-standard-model:rem:noble-gas-characterization"],
  tags: ["extracted-table"],
});
