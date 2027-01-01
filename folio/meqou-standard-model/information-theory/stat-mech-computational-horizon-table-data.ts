import { table } from "../../schema/builders";
export default table({
  label: "tbl:stat-mech-computational-horizon-table-data",
  title: "Dictionary between computational-horizon invariants and statistical mechanics",
  uses: ["rem:stat-mech-computational-horizon"],
  tags: ["extracted-table"],
});
