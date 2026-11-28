import { table } from "../../schema/builders";

export default table({
  label: "tbl:compute-libraries-crates-table-data",
  title: "Crates of the Rust workspace",
  uses: ["prose:compute-libraries-overview"],
  tags: ["compute"],
});
