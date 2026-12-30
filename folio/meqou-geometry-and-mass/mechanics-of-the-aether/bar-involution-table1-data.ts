import { table } from "../../schema/builders";
export default table({
  label: "tbl:bar-involution-table1-data",
  title: "Bar-symmetric and bar-skew idempotent projections",
  uses: ["meqou-foundations:def:bar-involution"],
  tags: ["extracted-table"],
});
